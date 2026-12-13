---
layout: default
title: Home
---
<section class="hero">
  <div class="wrap hero-grid">
    <div>
      <p class="eyebrow">University of Wisconsin–Eau Claire · Physics and Astronomy</p>
      <h1>Human-Centered Robotics and Intelligent Control</h1>
      <p class="lead">The Assistive Robotics &amp; Control Laboratory (ARC Lab) studies how robots and haptic devices can assist people safely, through hands-on experiments led by undergraduate researchers.</p>
      <p class="actions">
        <a class="btn btn-gold" href="{{ '/research/' | relative_url }}">Explore our research</a>
        <a class="btn btn-ghost" href="{{ '/join-us/' | relative_url }}">Join the lab</a>
      </p>
    </div>
    <img src="{{ '/assets/images/lab-xarm7-nao.jpg' | relative_url }}" width="1400" height="1050"
         alt="UFactory xArm 7 robotic arm reaching toward a small NAO humanoid robot in the ARC Lab">
  </div>
</section>

<section class="section">
  <div class="wrap">
    <h2>Research areas</h2>
    <div class="grid grid-3">
      {% for area in site.data.research_areas %}
      <div class="card card-accent">
        <h3>{{ area.title }}</h3>
        <p>{{ area.text }}</p>
      </div>
      {% endfor %}
    </div>
  </div>
</section>

<section class="section section-tint">
  <div class="wrap">
    <h2>Undergraduate research projects</h2>
    <div class="grid grid-3">
      {% for p in site.data.projects %}
      <article class="card project-card">
        {% if p.image and p.image != "" %}<img src="{{ p.image | relative_url }}" alt="{{ p.image_alt }}" loading="lazy">{% endif %}
        <h3><a href="{{ '/research/' | relative_url }}#{{ p.id }}">{{ p.title }}</a></h3>
        <p class="meta">{{ p.student }} · {{ p.platform }}</p>
        <p>{{ p.summary }}</p>
      </article>
      {% endfor %}
    </div>
  </div>
</section>

<section class="section">
  <div class="wrap">
    <h2>Recent news</h2>
    {% include news-list.html limit=4 %}
    <p><a href="{{ '/news/' | relative_url }}">All news</a></p>
  </div>
</section>
