# Keeps unfinished [placeholder] text off the published site.
#
# Anything in square brackets in _data/*.yml or _config.yml's lab block is treated as a to-do, unless it
# is a Markdown link such as [text](https://...). When the site is built:
#   - a list entry whose name, title, headline or date holds a placeholder is left out
#   - in any other field the placeholder is removed, and the field is hidden if nothing is left
# The source files are never changed, and the build log lists what was hidden.
module Beacon
  module Placeholders
    PATTERN = /(?<b>\[(?:[^\[\]]|\g<b>)*\])(?!\()/
    KEY_FIELDS = %w[name title headline date].freeze

    module_function

    def placeholder?(value)
      value.is_a?(String) && value.match?(PATTERN)
    end

    def clean(value, path, hidden)
      case value
      when String
        return value unless placeholder?(value)
        hidden << path
        rest = value.gsub(PATTERN, "").squeeze(" ").strip
        rest.match?(/[[:alnum:]]/) ? rest : nil
      when Array
        value.each_with_index.filter_map do |item, i|
          label = "#{path}[#{i + 1}]"
          if item.is_a?(Hash) && KEY_FIELDS.any? { |f| placeholder?(item[f]) }
            hidden << label
            next
          end
          clean(item, label, hidden)
        end
      when Hash
        value.to_h { |k, v| [k, clean(v, "#{path}.#{k}", hidden)] }
      else
        value
      end
    end
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  hidden = []
  site.data.each_key { |k| site.data[k] = Beacon::Placeholders.clean(site.data[k], k, hidden) }
  site.config["lab"] = Beacon::Placeholders.clean(site.config["lab"], "lab", hidden)
  Jekyll.logger.info "Placeholders:", "hid #{hidden.size} (#{hidden.join(', ')})" unless hidden.empty?
end
