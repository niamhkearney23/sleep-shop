# Outreach: the posted paper

Two things work together.

1. `paper.html` is the A4 sheet you post to a partner. Side 1 is a marked sample
   paper. Side 2 asks "Would you have shortlisted them?" and carries a QR code.
2. `../sit/index.html` is the page the QR code opens. The partner answers one
   question in three minutes and gets a mark with the reasons.

The marking is done by `../site/netlify/functions/mark.mts`, which runs on the same
Netlify site as the page. It calls Claude through Netlify's AI Gateway, so there is
no API key to keep. It uses the Netlify team's credits, and it saves no answers.

`Sit.gs` is an older version of the same marker for Google Apps Script. It is not in
use. If you ever switch to it, change the marking instructions in both places.

## Blanks

| Where | What to paste |
|---|---|
| `../sit/index.html` and `../../hireflows.html`, `BOOKING_LINK` | Optional. A real Calendly link or `mailto:` address. Left blank, no booking link is shown anywhere. |
| `paper.html`, `SIT_PAGE_URL` | Already set. Change it if the site moves to its own domain, before printing. |

Opened as a file on a computer, the sit page runs as a preview: nothing is sent and
no mark is shown.

## Printing

Open `paper.html`, press "Print or save as PDF", choose A4, both sides, 100%
scale. Write the partner's name after "Dear" and sign it by hand.

## Things to know

- The sample applicant on the paper is made up, and the paper says so.
- The sit page is public. `DAILY_LIMIT` in `mark.mts` caps how many answers are marked
  per day (20, starting again at midnight in Kuala Lumpur), so a shared link cannot
  run up the bill. Raise it before a large mailing. In testing one mark used about
  1,050 tokens in and 190 out, which is roughly 1.5 Netlify credits.
- `vendor/qrcode.js` is an open-source QR code library (MIT licence, Kazuhiko Arase).

## Where it is online

- Landing page: https://hireflows-law.netlify.app/
- Three-minute page: https://hireflows-law.netlify.app/sit/

The Netlify project is `hireflows-law`. It does not update when this repository
changes. After editing a page or the marker, run `sh hireflows/build-site.sh OUTPUT_FOLDER`
and upload that folder to the project. The applicant form is not included.
