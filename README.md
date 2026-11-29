# mia luna chen — portfolio source

Hugo source for **https://mialunachen.github.io**.

- This repo (`blog`) holds the source: Markdown posts, images, config and layout tweaks.
- `public/` is a git submodule pointing at [`mialunachen.github.io`](https://github.com/mialunachen/mialunachen.github.io), which is the built HTML that GitHub Pages serves.
- `themes/pehtheme-hugo/` is the [Pehtheme Hugo](https://github.com/fauzanmy/pehtheme-hugo) theme (git submodule, pinned).

## Set up on a new computer

1. Install [Git](https://git-scm.com/download/win) and **Hugo extended v0.136.5**
   (`hugo_extended_0.136.5_windows-amd64.zip` from the
   [Hugo releases page](https://github.com/gohugoio/hugo/releases/tag/v0.136.5); put `hugo.exe` in a folder on your PATH).
   Newer Hugo versions may need template updates, so stick with this version unless you mean to upgrade.
2. Clone with submodules:
   ```
   git clone --recurse-submodules https://github.com/mialunachen/blog.git
   ```

## Everyday workflow

Preview locally (auto-reloads as you edit), then open http://localhost:1313:
```
hugo server --renderToMemory --buildDrafts
```
(`--renderToMemory` keeps preview files out of `public/`; without it, Hugo writes test pages into the live-site folder.
`deploy` cleans that up anyway, but this keeps `public/` tidy. `--buildDrafts` shows pages marked `draft: true`,
such as the portfolio while it's in progress; drafts are never published.)

Write a new post:
```
hugo new content posts/2026/my-new-project.md
```
Fill in the front matter (title, description, `image`, tags) and set `draft: false` when it's ready.

Publish (builds the site, updates the live website, and backs up this source repo):
```
.\deploy "Add my new project post"
```

## Where things live

| What | Where |
| --- | --- |
| Posts | `content/posts/<year>/<name>.md` |
| About page | `content/about.md` |
| Portfolio cover slide | `content/portfolio/_index.md` (layout: `layouts/portfolio/list.html`, styles: `assets/css/portfolio.css`) |
| Portfolio projects | `content/portfolio/<project>/index.md`, with that project's images in the same folder |
| Tools page (`/tools/`) | `content/tools/_index.md` (layout: `layouts/tools/list.html`) |
| A tool, e.g. the velocity triangle plotter | `content/tools/velocity-triangles.md` (notes shown under the tool; `tool:` in its front matter picks `layouts/partials/tools/<name>.html` + `assets/js/tools/<name>.js`; styles: `assets/css/tools.css`) |
| "Categories" labels (these are Hugo *tags*; URL is `/tags/`) | `content/tags/_index.md`, plus `content/tags/<tag>/_index.md` to fix a tag's display name |
| Images (thumbnails, profile pics) | `assets/images/` |
| Images used inside posts | `assets/content_pics/<post-folder>/` — reference them as `/content_pics/<post-folder>/<file>` |
| Site settings, menu, author | `hugo.toml` |
| Search-engine tags (description, link previews, structured data, Google Search Console code) | `layouts/partials/head/seo.html`; the home-page description and `googleSiteVerification` are in `hugo.toml`, each page's comes from its `description:` front matter |
| robots.txt (points search engines to the sitemap) | `layouts/robots.txt` |
| Google Analytics (visitor stats) | measurement ID in `hugo.toml` under `[services.googleAnalytics]`; added to the live site only, not the local preview |
| Google Search Console ownership file (keep it, or the site loses its verification) | `assets/googlee258ab30ffa61719.html`, served at `/googlee258ab30ffa61719.html` |
| Layout changes vs. the stock theme | `layouts/` (files here override `themes/pehtheme-hugo/layouts/`) |

Everything in `assets/` is also published as-is (see `[module.mounts]` in `hugo.toml`), so `assets/content_pics/foo.jpg` is served at `/content_pics/foo.jpg`.

## Content cheatsheet

```markdown
{{</* figure src="/content_pics/seat-calcs/side_loads.png" title="Caption shown under the image" */>}}

{{</* youtube Jp5ZYukhFeg */>}}

{{</* slider dir="content_pics/welding-progression" */>}}          <!-- every image in that folder, 600x450 -->
{{</* slider dir="content_pics/seat_manufacturing" height="600" */>}}

<div class="aside" align="center">
<img src="/content_pics/frame-welding/rolling.jpg" width="500">
</div>
```

Raw HTML is allowed in posts (`markup.goldmark.renderer.unsafe = true`).
The About page is pinned to the top of the home page because it has the `feature` tag.

## Portfolio

One page (`/portfolio/`) that scrolls through 16:9 slides like a slide deck, following the
[MIT MechE CommKit portfolio guidelines](https://mitcommlab.mit.edu/meche/commkit/portfolio/): a cover slide, a contents
slide, then for each project an overview slide (title, outcome, my contribution, hero image: the CommKit "inverted pyramid")
followed by a few detail slides. Projects are ordered by `weight`.

- The **overview slide** is built from the project's front matter in `content/portfolio/<project>/index.md`.
- The **detail slides** are the Markdown body:

```markdown
{{</* slide title="A frame model correlated to torsion tests" */>}}
{{</* text */>}}
Short paragraph, then bullets. Keep it brief: the visuals carry the slide.
{{</* todo */>}}Yellow drafting note: delete before publishing{{</* /todo */>}}
{{</* /text */>}}
{{</* visuals cols="2" fit="cover" */>}}            <!-- cols: wrap into a grid; fit="cover": crop photos to fill -->
{{</* pimg src="pack-render.png" caption="Image in this project's folder" */>}}
{{</* pimg src="content_pics/frame-FEA/MY25-frame.png" caption="...or anywhere in assets/" */>}}
{{</* pvideo id="fD5DXWP6z3A" caption="Plays on the site; a thumbnail with a link in the PDF" */>}}
{{</* /visuals */>}}
{{</* /slide */>}}
```

Text takes the left third of a slide and visuals the right two thirds (`layout="even"` on `slide` makes them equal,
`layout="wide"` gives visuals three quarters; `wide="true"` on a `pimg` spans a full row of a `cols` grid);
leave out `text` or `visuals` for a full-width slide. In the preview, a slide with too much content gets a red outline,
and a missing image shows a dashed "Add image" box.

**PDF and PowerPoint:** run `.\export-portfolio` to write `exports\Mia-Luna-Chen-Portfolio.pdf` (one slide per
13.333 × 7.5 in page, links clickable) and `exports\Mia-Luna-Chen-Portfolio.pptx` (one picture per slide). Visitors can
also click "Download PDF" on the page, which prints it the same way.

The portfolio is live. To hide it (and its menu link) again, set `draft: true` in `_index.md`; a new project stays
hidden while its own `index.md` says `draft: true`. Remove any `todo` notes before publishing.

If a style change in `assets/css/` doesn't show up in `hugo server`, stop and restart it (Hugo sometimes misses changes
to files inside OneDrive).
