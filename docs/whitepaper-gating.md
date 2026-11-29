# Whitepaper gating decision

The whitepaper PDF is a lead magnet at:

`/downloads/spatia-give-the-camera-an-arm.pdf`

It is reachable by anyone who has the URL. `robots.txt` is not access control, so the site now does the honest thing:

- The **HTML whitepaper page** is fully indexable and carries the argument, the 100% vs 86% story, the FAQ and the video transcript. That is the page AI engines and search should cite.
- The **PDF** is excluded from every crawler group in `robots.txt`, including the named AI bots. It is not in the sitemap.
- The form and email flow still deliver the PDF to a real visitor.

This keeps the lead magnet out of search results without pretending a public static file is private.

## If the PDF must be a hard gate

A static file under `public/` cannot be gated. To make it private:

1. Move the PDF to private R2 or KV storage.
2. Add a Worker route that validates a short-lived signed token before streaming the file.
3. Send the signed link in the visitor email instead of the public path.
4. Remove the file from `public/downloads/`.

Until that exists, treat the PDF URL as public. Do not put confidential material in it.
