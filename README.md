# path-works.net website

Source of the [path-works.net](https://www.path-works.net/) website.

## Acknowledgements

This site utilizes following tools and resources

* [Hugo](https://gohugo.io/)
* Theme: [Beautiful Hugo](https://themes.gohugo.io/themes/beautifulhugo/) (vendored under `themes/beautifulhugo`)
  * Integrated additions (ported from the previous Pelican `notmyidea-cms` theme)
    * [glightbox](https://github.com/biati-digital/glightbox) — lightbox for all article/page images
    * Japanese line-breaks — prose in the `.md` sources is wrapped for
      readability and Hugo's Goldmark CJK extension
      (`[markup.goldmark.extensions.cjk]`) renders those wrapped lines without
      inserting a space (replaces the old Pelican `japanese_linebreaks`
      extension)
