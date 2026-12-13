---
title: Join Us
permalink: /join-us/
heading: Join the ARC Lab
lead: UW–Eau Claire undergraduates interested in robotics, control or haptics are welcome to get in touch.
---
## What you can work on

- Assistive robotic manipulation and safety-aware control
- Haptic interaction and force-feedback experiments
- Vision-based control of robotic hardware
- Modeling, simulation and data analysis

## What you will practice

Designing an experiment, programming real hardware, collecting and analyzing data, documenting your work on GitHub, and presenting it. ARC Lab students have presented posters, co-authored a conference paper and submitted abstracts to national meetings.

## Who should write

Curiosity and reliability matter more than prior robotics experience. Programming (Python, C++ or MATLAB), mechanics, electronics or mathematics coursework are all useful starting points. Openings and funding vary by semester.

## How to apply

Email **[{{ site.email }}](mailto:{{ site.email }}?subject=ARC%20Lab%20undergraduate%20research)** with:

1. Your name, major and year
2. Which project or topic interests you, and why
3. Relevant courses, skills or projects (a short résumé is welcome)
4. Your approximate weekly availability

## Current projects and repositories

<ul>
{% for p in site.data.projects %}
  <li><a href="{{ '/research/' | relative_url }}#{{ p.id }}">{{ p.title }}</a> ({{ p.student }}){% if p.github_repo and p.github_repo != "" %} · <a href="{{ p.github_repo }}">code</a>{% endif %}{% if p.documentation_url and p.documentation_url != "" %} · <a href="{{ p.documentation_url }}">documentation</a>{% endif %}</li>
{% endfor %}
</ul>

Lab code is organized under the [ARC Lab GitHub organization]({{ site.lab_github_url }}).

## Contact

<address>
Rohit Singla, Ph.D., Faculty Lead, ARC Lab<br>
{{ site.department }}<br>
Phillips Science Hall 233<br>
{{ site.university }}, {{ site.city }}<br>
<a href="mailto:{{ site.email }}">{{ site.email }}</a>
</address>
