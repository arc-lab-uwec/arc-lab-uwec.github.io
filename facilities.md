---
title: Facilities
permalink: /facilities/
lead: Experimental platforms used for ARC Lab research, in the Department of Physics and Astronomy at Phillips Science Hall.
---
<div class="grid grid-2">
  {% for item in site.data.facilities %}
  <article class="card facility">
    {% if item.image and item.image != "" %}<img src="{{ item.image | relative_url }}" alt="{{ item.image_alt }}" loading="lazy">{% endif %}
    <h2>{{ item.name }}</h2>
    <p>{{ item.text }}</p>
    {% if item.specs.size > 0 %}<ul>{% for s in item.specs %}<li>{{ s }}</li>{% endfor %}</ul>{% endif %}
  </article>
  {% endfor %}
</div>

## Software tools

ROS 2 · xArm Python SDK · OpenHaptics SDK · CHAI3D · MATLAB/Simulink · Python
