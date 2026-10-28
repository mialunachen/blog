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
hugo server --renderToMemory
```
(`--renderToMemory` keeps preview files out of `public/`; without it, Hugo writes test pages into the live-site folder.
`deploy` cleans that up anyway, but this keeps `public/` tidy.)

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
| Portfolio page | `content/portfolio/_index.md` (layout: `layouts/portfolio/list.html`) |
| "Categories" labels (these are Hugo *tags*; URL is `/tags/`) | `content/tags/_index.md`, plus `content/tags/<tag>/_index.md` to fix a tag's display name |
| Images (thumbnails, profile pics) | `assets/images/` |
| Images used inside posts | `assets/content_pics/<post-folder>/` — reference them as `/content_pics/<post-folder>/<file>` |
| Site settings, menu, author | `hugo.toml` |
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
