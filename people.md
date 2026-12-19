---
title: People
permalink: /people/
lead: A faculty-led lab built around undergraduate researchers.
description: Faculty Lead and undergraduate researchers of the ARC Lab at UW–Eau Claire.
---
{% assign f = site.data.people.faculty %}
<h2>Faculty Lead</h2>
<div class="profile">
  <img src="{{ f.photo | relative_url }}" width="700" height="875" alt="Portrait of Dr. Rohit Singla">
  <div>
    <h3>{{ f.name }}</h3>
    <p class="meta">{{ f.title }} · <strong>{{ f.lab_role }}</strong><br>{{ f.department }}<br>{{ f.program }}</p>
    <p class="meta">{{ f.office }} · <a href="mailto:{{ f.email }}">{{ f.email }}</a></p>
    <p class="actions">
      {% if site.personal_site_url and site.personal_site_url != "" %}<a class="btn" href="{{ site.personal_site_url }}">Personal faculty website</a>{% endif %}
      <a class="btn btn-outline" href="{{ site.scholar_url }}">Google Scholar</a>
    </p>
    {% for para in f.bio %}<p>{{ para }}</p>{% endfor %}
    <p class="meta"><strong>Education:</strong> {% for e in f.education %}{{ e.degree | split: "," | first }}, {{ e.school | split: "," | first }} ({{ e.year }}){% unless forloop.last %} · {% endunless %}{% endfor %}</p>
  </div>
</div>

{% if f.show_extended %}
<h3>Selected research talks</h3>
<ul>
  {% for t in f.talks %}<li>{{ t }}</li>{% endfor %}
</ul>

<h3>Peer review service</h3>
<p>{{ f.reviewing | join: " · " }}</p>
{% endif %}

<h2>Undergraduate researchers</h2>
<div class="grid grid-3">
  {% for s in site.data.people.students %}
  {% assign p = site.data.projects | where: "id", s.project_id | first %}
  <div class="card card-accent">
    <h3>{{ s.name }}</h3>
    <p class="meta">{{ s.role }}</p>
    <p><a href="{{ '/research/' | relative_url }}#{{ p.id }}">{{ p.title }}</a></p>
    {% include project-links.html project=p %}
  </div>
  {% endfor %}
</div>
