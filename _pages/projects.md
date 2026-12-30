---
title: Projects & Funding
layout: page
permalink: /projects/
lead: "Funded projects and the organizations that support our work."
banner_photo: oregon_coast
---

<section class="org-section" aria-labelledby="funders">
<h2 id="funders">Funders and contracting partners</h2>
<p class="section-intro">Our work is supported by grants and contracts from federal and state agencies and the University of Oregon, and carried out with schools and community organizations.</p>
{% include org-list.html %}
</section>

{% assign ongoing = site.data.projects | where: "ongoing", 1 %}
{% assign past = site.data.projects | where: "ongoing", 0 %}

## Active projects
<div class="project-list" markdown="0">
{% for project in ongoing %}
<article class="project-card" id="project-{{ forloop.index }}">
<div class="project-side">
<span class="status-pill">Active</span>
<span class="project-period">{{ project.period }}</span>
</div>
<div class="project-main">
<span class="work-kicker">{{ project.kicker }}</span>
<h3>{{ project.title }}</h3>
<dl class="project-facts">
<dt>Funder</dt><dd>{{ project.funder }}</dd>
<dt>Lead</dt><dd>{{ project.lead }}</dd>
{% if project.members %}<dt>Team</dt><dd>{{ project.members }}</dd>{% endif %}
</dl>
<div class="project-summary">{{ project.summary | markdownify }}</div>
</div>
</article>
{% endfor %}
</div>

{% if past.size > 0 %}
## Completed projects
<div class="project-list" markdown="0">
{% for project in past %}
<article class="project-card past">
<div class="project-side"><span class="status-pill done">Completed</span><span class="project-period">{{ project.period }}</span></div>
<div class="project-main">
<span class="work-kicker">{{ project.kicker }}</span>
<h3>{{ project.title }}</h3>
<dl class="project-facts"><dt>Funder</dt><dd>{{ project.funder }}</dd><dt>Lead</dt><dd>{{ project.lead }}</dd></dl>
<div class="project-summary">{{ project.summary | markdownify }}</div>
</div>
</article>
{% endfor %}
</div>
{% endif %}
