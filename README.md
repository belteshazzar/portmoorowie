# portmoorowie.org.au

The [Port Moorowie](https://portmoorowie.org.au) web site, as an
[mdy-docs](https://github.com/mdy-docs/mdy-docs) site.

```sh
npm run dev      # http://localhost:4321, reloads on save
npm run build    # writes dist/, which works on any web host
npm run deploy   # builds, then publishes to GitHub Pages
```

Both use [mdy-docs](https://github.com/mdy-docs/mdy-docs) from a checkout beside
this one, at `../mdy-docs`, with its own `npm install` done.

The site is at <https://belteshazzar.github.io/portmoorowie/>. `npm run deploy`
puts what is in this folder there, by way of the `gh-pages` branch; pushing to
`main` does not.

| To change               | Edit                                             |
| ----------------------- | ------------------------------------------------ |
| A page                  | `pages/<name>.mdy`; a new file is a new page     |
| Newsletters             | `data/newsletters.yaml`, newest first            |
| Photo albums            | `data/gallery.yaml`                              |
| The history timeline    | `data/history.yaml`                              |
| The menu, site title    | the top of `main.mdy`                            |
| Header, footer          | `components/base.mdy`                            |
| Colours, fonts, spacing | `static/style.css`                               |

## Photos, videos and PDFs

These are in `static/media/`:

| Folder               | What goes in it                                            |
| -------------------- | ---------------------------------------------------------- |
| `galleries/<album>/` | An album's photos, listed in `data/gallery.yaml`           |
| ↳ `thumbs/`          | A 240 × 160 copy of each, named `thumbs-` + the photo name |
| ↳ `videos/`          | The album's videos, if it has any                          |
| `newsletters/`       | Newsletter PDFs, listed in `data/newsletters.yaml`         |
| `pages/<page>/`      | The hero photo and other pictures on that page             |
