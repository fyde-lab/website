# Fyde website

The landing page for [Fyde](https://github.com/fyde-lab/application): one static HTML page and
one stylesheet. No framework, no build step, no tracking.

```sh
nix-shell                # or direnv: Python and cwebp
python3 -m http.server   # then open http://localhost:8000
```

Any static host works (GitHub Pages, Netlify, an nginx folder).

## Where things come from

- **Colours, type, radii**: the app's own tokens, from `application/design/kit/tokens.css`
  (which mirrors `shared/.../theme/`). Light and dark follow the visitor's system setting.
- **Fonts**: Public Sans and IBM Plex Mono, the files the app bundles.
- **Logo**: `application/design/kit/fyde-logo.svg`.
- **Screenshots**: `application/design/current/screens/`, the app's real screens rendered from
  sample data, resized to WebP (`cwebp -q 86 -resize 1600 0 in.png -o assets/img/out.webp`, 640
  wide for phone screens). Re-export them when the app's look changes.

Keep the copy factual: every claim on the page should be true of the app as it ships today.

## License

The website's code and text are licensed under the
[GNU Affero General Public License v3.0 or later](LICENSE).

The bundled fonts keep their own license, the SIL Open Font License 1.1: Public Sans
(U.S. General Services Administration, https://github.com/uswds/public-sans) and IBM Plex Mono
(IBM, https://github.com/IBM/plex).
