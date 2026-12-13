# ARC Lab website

Source for <https://arc-lab-uwec.github.io/>, the website of the Assistive
Robotics & Control Laboratory at the University of Wisconsin–Eau Claire.
GitHub Pages builds it automatically from the `main` branch, root folder.

## Edit the site

| To change | Edit |
|---|---|
| News items | `_data/news.yml` |
| Papers, posters, abstracts | `_data/publications.yml` |
| Student projects and repository links | `_data/projects.yml` |
| Faculty profile and students | `_data/people.yml` |
| Equipment | `_data/facilities.yml` |
| Funding | `_data/funding.yml` |
| Contact details, external links | `_config.yml` |
| Page text | the `.md` files |
| Colors and layout | `assets/css/style.css` |

**Switches you can flip**

* `_data/publications.yml`: `selected: true/false` on each faculty paper shows or hides it on the Publications page.
* `_data/people.yml`: `show_extended: true` adds research talks and peer-review service to the People page.
* `_config.yml`: `personal_site_url` is empty on purpose until your personal site exists. Add its address to show the link on the People page and in the footer.
* `_data/funding.yml`: `show_amounts: true` shows dollar amounts on the Research page.

YAML is picky: keep the indentation and put quotes around text containing `: `.

## Preview on your Mac

Check what you have:

```bash
ruby -v
which brew
```

macOS ships Ruby 2.6, which is too old. Install [Homebrew](https://brew.sh) if
`which brew` prints nothing, then:

```bash
brew install ruby@3.3
cd "$HOME/Desktop/ARC LAB/Lab_GithUb/arc-lab-uwec.github.io"
bash preview.sh
```

Open <http://127.0.0.1:4000>. The first run takes a few minutes. Control+C stops it.
Previewing is optional; GitHub builds the site without it.

## Publish (first time)

Run these **inside this website folder only**. The folder above it holds CVs and
emails that must never be uploaded.

```bash
cd "$HOME/Desktop/ARC LAB/Lab_GithUb/arc-lab-uwec.github.io"
git init -b main
git remote add origin https://github.com/arc-lab-uwec/arc-lab-uwec.github.io.git
git fetch origin
git reset origin/main        # keeps your files, builds on the existing commit
git add .
git status                   # read the list: website files only
git commit -m "Add ARC Lab website"
git push -u origin main
```

* If Git asks who you are:
  `git config user.name "Rohit Singla"` and `git config user.email "singlar@uwec.edu"`.
* GitHub does not accept your account password here. Sign in first with
  `brew install gh` then `gh auth login`, or use GitHub Desktop (below).
* If the push is rejected, **do not force it**. Run `git pull --rebase` and push again.

**GitHub Desktop instead:** clone `arc-lab-uwec/arc-lab-uwec.github.io` to a new
location, copy everything from this folder into the clone (press Command+Shift+.
in Finder to see `.gitignore`), then Commit to main and Push origin.

## Check it is live

1. On GitHub: **Settings → Pages** should say *Deploy from a branch*, `main`, `/ (root)`.
2. The **Actions** tab shows a green check after one to a few minutes.
3. Open <https://arc-lab-uwec.github.io/>, click every menu item, and check it on a phone.
4. Keep the old Google Site until you are satisfied.

## Later updates

```bash
git pull
# edit files
git add .
git commit -m "Describe the change"
git push
```

## GitHub and lab workflow (for students)

1. Create a free GitHub account and ask Dr. Singla for an invitation to the
   `arc-lab-uwec` organization.
2. Use one repository per project, named plainly, e.g. `spoon-delivery-safety`.
   Start it **private**; make it public only after faculty approval.
3. Include a `README.md` (goal, hardware, how to run, who to contact), your code,
   and a short experiment log.
4. Work on a branch and open a pull request for review:
   ```bash
   git switch -c add-trial-logging
   git add logger.py
   git commit -m "Log TCP position for each trial"
   git push -u origin add-trial-logging
   ```
5. Never commit passwords, personal information, data about people, unpublished
   manuscripts, or large raw data or video files.
6. When a repository or write-up is ready to share, add its address to your entry
   in `_data/projects.yml` (`github_repo`, `documentation_url`) through a pull
   request. The buttons then appear on the Research and People pages.

## Content rules

* Label status accurately: **submitted**, **accepted**, **presented**, **published**.
* Never guess a DOI, page range or author list.
* No student photos or biographies without the student's explicit permission.
* Use only the lab's own photographs. Do not add UW–Eau Claire logos or seals.
* Equipment specifications should match the manufacturer's documentation.
* `.gitignore` blocks PDF and Word files. To publish a PDF on purpose, add it
  with `git add -f path/to/file.pdf`.

## Open items

- [ ] Author list for the accepted *Quantum Information Processing* article
- [ ] Titles and authors of the NCUR 2027 abstracts, and the decisions
- [ ] Photo of the vision-controlled tendon-driven robotic hand
- [ ] Project repository links
- [ ] After January 22, 2027: update the WcAISR presentation entry
