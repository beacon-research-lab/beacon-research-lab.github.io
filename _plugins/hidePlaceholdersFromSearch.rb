# Keeps unfinished [placeholder] text out of search results.
#
# After the site is built, each page is checked for text in [square brackets]:
#   - in a page's main content: the page gets a "noindex" tag and is left out of sitemap.xml
#   - on the home page, or in the shared footer: only that text is marked "data-nosnippet",
#     because hiding the home page would hide the whole site
# Pages return to search on the next build after the real text is in. The build log lists hidden pages.
module Beacon
  module SearchPlaceholders
    PATTERN = /\[(?=[[:alpha:]])(?:[^\[\]\n]|\g<0>)*\]/
    SKIP = %r{<(script|style)\b.*?</\1>|<!--.*?-->|<[^>]+>}m
    NOINDEX = %(<meta name="robots" content="noindex">)

    module_function

    def placeholder?(html)
      html.gsub(SKIP, "").match?(PATTERN)
    end

    def hide_page(page)
      page.output = page.output.sub("</head>") { "  #{NOINDEX}\n</head>" }
    end

    def hide_text(page)
      page.output = page.output.sub(%r{<body.*</body>}m) do |body|
        body.gsub(PATTERN) { |text| "<span data-nosnippet>#{text}</span>" }
      end
    end

    def drop_from_sitemap(site, urls)
      sitemap = site.pages.find { |p| p.url == "/sitemap.xml" } or return
      urls.each do |url|
        loc = Regexp.escape("#{site.config['url']}#{site.config['baseurl']}#{url}")
        sitemap.output = sitemap.output.sub(%r{<url>\s*<loc>#{loc}</loc>.*?</url>\n?}m, "")
      end
    end
  end
end

Jekyll::Hooks.register :site, :post_render do |site|
  search = Beacon::SearchPlaceholders
  hidden = []
  site.pages.each do |page|
    next unless page.output_ext == ".html" && page.output
    main = page.output[%r{<main\b.*</main>}m].to_s
    if page.url != "/" && search.placeholder?(main)
      search.hide_page(page)
      hidden << page.url
    else
      search.hide_text(page)
    end
  end
  search.drop_from_sitemap(site, hidden)
  Jekyll.logger.info "Search:", "hid unfinished pages #{hidden.join(', ')}" unless hidden.empty?
end
