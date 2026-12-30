---
title: About
layout: page
permalink: /about/
lead: "Applied research to prevent suicide and strengthen the systems that keep people safe and well."
banner_photo: oregon_treeline
---

<h2 id="research">Our research</h2>

We pair large state administrative and epidemiological datasets with close partnerships in schools, health systems and state agencies. The result is research designed from the start to inform decisions.

{% for theme in site.data.research_themes %}
<section class="theme-card" id="{{ theme.key }}" aria-labelledby="{{ theme.key }}-title">
{% if theme.image %}<img src="{{ '/images/research/' | append: theme.image | relative_url }}" alt="" class="theme-img">{% endif %}
<div>
<span class="focus-num big" aria-hidden="true">{{ theme.number }}</span>
<h3 id="{{ theme.key }}-title">{{ theme.title }}</h3>
{{ theme.description | markdownify }}
{% if theme.members %}<p class="meta">Team: {{ theme.members }}</p>{% endif %}
{% assign theme_query = "@*[tag=" | append: theme.key | append: "]*" %}
{% capture papers %}{% bibliography --query {{ theme_query }} %}{% endcapture %}
{% if papers contains "<li>" %}<a class="pub-btn" data-toggle="collapse" href="#{{ theme.key }}-papers" role="button" aria-expanded="false" aria-controls="{{ theme.key }}-papers">Selected papers<span class="sr-only"> on {{ theme.title | downcase }}</span></a>
<div class="collapse" id="{{ theme.key }}-papers">
<div class="publications">{{ papers }}</div>
</div>{% endif %}
</div>
</section>
{% endfor %}
