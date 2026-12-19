---
title: Publications
permalink: /publications/
heading: Publications and Presentations
lead: Work produced with ARC Lab students is listed separately from earlier faculty scholarship.
description: Publications and presentations from the ARC Lab and its faculty lead.
---
<h2 id="lab">ARC Lab research outputs</h2>

<h3>Conference papers</h3>
{% include lab-output.html items=site.data.publications.lab_papers %}

<h3>Student posters</h3>
{% include lab-output.html items=site.data.publications.lab_presentations %}

<h3>Abstracts submitted to NCUR 2027</h3>
{% include lab-output.html items=site.data.publications.lab_submissions %}

<h2 id="faculty-recent">Recent faculty article</h2>
{% include lab-output.html items=site.data.publications.faculty_in_press %}

<h2 id="faculty">Selected prior faculty scholarship</h2>
<p>Peer-reviewed work by Dr. Singla on teleoperation, robot control and related topics, much of it completed before the ARC Lab was established. This is a selection; the full record is on <a href="{{ site.scholar_url }}">Google Scholar</a>.</p>

<h3>Journal articles</h3>
{% include citations.html items=site.data.publications.faculty_journals %}

<h3>Conference papers and book chapters</h3>
{% include citations.html items=site.data.publications.faculty_conferences %}
