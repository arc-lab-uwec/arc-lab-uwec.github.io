---
title: Research
permalink: /research/
lead: Human-centered robotics and intelligent control, studied through experiments that undergraduates help design, run and report.
description: ARC Lab research projects in safety-aware assistive manipulation, haptic guidance and vision-controlled robotic hands.
---
<h2>Current undergraduate projects</h2>

{% for p in site.data.projects %}
<article class="project{% unless p.image and p.image != "" %} project-noimage{% endunless %}" id="{{ p.id }}">
  <div>
    <h3>{{ p.title }}</h3>
    <p class="meta"><strong>{{ p.student }}</strong> · {{ p.platform }} · {{ p.status }}</p>
    <p>{{ p.summary }}</p>
    <ul>
      {% for f in p.focus %}<li>{{ f }}</li>{% endfor %}
    </ul>
    {% if p.preliminary_finding and p.preliminary_finding != "" %}
    <p class="finding"><strong>Preliminary finding.</strong> {{ p.preliminary_finding }}</p>
    {% endif %}
    {% include project-links.html project=p %}
  </div>
  {% if p.image and p.image != "" %}<img src="{{ p.image | relative_url }}" alt="{{ p.image_alt }}" loading="lazy">{% endif %}
</article>
{% endfor %}

<h2>Research areas</h2>
<div class="grid grid-3">
  {% for area in site.data.research_areas %}
  <div class="card card-accent">
    <h3>{{ area.title }}</h3>
    <p>{{ area.text }}</p>
  </div>
  {% endfor %}
</div>

<h2 id="funding">Research support</h2>
{% if site.data.funding.show_amounts %}
<p>{{ site.data.funding.year }} internal collaborative awards at UW–Eau Claire total <strong>{{ site.data.funding.total }}</strong>, including approximately <strong>{{ site.data.funding.student_support }}</strong> for undergraduate wages and stipends.</p>
<div class="table-scroll">
<table>
  <thead><tr><th scope="col">Award</th><th scope="col">Amount</th></tr></thead>
  <tbody>
    {% for a in site.data.funding.awards %}<tr><td>{{ a.name }}</td><td>{{ a.amount }}</td></tr>{% endfor %}
  </tbody>
</table>
</div>
{% else %}
<p>In {{ site.data.funding.year }}, ARC Lab research is supported by internal collaborative awards at UW–Eau Claire, which include support for undergraduate wages and stipends:</p>
<ul>
  {% for a in site.data.funding.public_awards %}<li>{{ a }}</li>{% endfor %}
</ul>
{% endif %}
