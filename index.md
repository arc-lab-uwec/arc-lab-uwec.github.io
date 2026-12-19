---
layout: default
title: Assistive Robotics & Control Laboratory
description: Undergraduate research in assistive robotics, haptics and control at the University of Wisconsin–Eau Claire.
---
<section class="hero">
  <div class="wrap hero-grid">
    <div>
      <h1>Human-Centered Robotics and Intelligent Control</h1>
      <p class="lead">The Assistive Robotics &amp; Control Laboratory (ARC Lab) studies how robots and haptic devices can assist people safely, through hands-on experiments carried out by undergraduate researchers with faculty mentorship.</p>
      <p class="actions">
        <a class="btn btn-gold" href="{{ '/research/' | relative_url }}">Explore our research</a>
        <a class="btn btn-ghost" href="{{ '/join-us/' | relative_url }}">Join the lab</a>
      </p>
    </div>
    <img src="{{ '/assets/images/lab-xarm7-nao.jpg' | relative_url }}" width="1400" height="1050"
         alt="UFactory xArm 7 robotic arm reaching toward a small NAO humanoid robot in the ARC Lab">
  </div>
</section>

<section class="section section-tint">
  <div class="wrap">
    <h2>Undergraduate research projects</h2>
    <div class="grid grid-3 grid-projects">
      {% for p in site.data.projects %}
      <article class="card card-accent">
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
