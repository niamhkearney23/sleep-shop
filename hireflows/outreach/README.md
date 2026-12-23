# Outreach: the posted paper

Two things work together.

1. `paper.html` is the A4 sheet you post to a partner. Side 1 is a marked sample
   paper. Side 2 asks "Would you have shortlisted them?" and carries a QR code.
2. `../sit/index.html` is the page the QR code opens. The partner answers one
   question in three minutes and gets a mark with the reasons.

`Sit.gs` is the small script that does the marking. It runs in your own Google
account and holds your Claude API key. It saves nothing.

## Before you print

Three blanks must be filled in, in this order. The booking link is optional.

| Where | What to paste |
|---|---|
| `Sit.gs` | Follow the setup steps at the top of the file. They give you a web app URL. |
| `../sit/index.html`, `ENDPOINT` | That web app URL. |
| `../sit/index.html` and `../../hireflows.html`, `BOOKING_LINK` | Optional. A real Calendly link or `mailto:` address. Left blank, no booking link is shown anywhere. |
| `paper.html`, `SIT_PAGE_URL` | The public address of the sit page once it is online. |

Until `ENDPOINT` is set, the sit page runs as a preview: nothing is sent and no
mark is shown. Until `SIT_PAGE_URL` is set, the paper prints an empty dashed box
where the QR code goes.

## Printing

Open `paper.html`, press "Print or save as PDF", choose A4, both sides, 100%
scale. Write the partner's name after "Dear" and sign it by hand.

## Things to know

- The sample applicant on the paper is made up, and the paper says so.
- The sit page is public. `SIT_DAILY_LIMIT` in `Sit.gs` caps how many answers are
  marked per day, so a shared link cannot run up your API bill.
- `vendor/qrcode.js` is an open-source QR code library (MIT licence, Kazuhiko Arase).

## Where it is online

- Landing page: https://hireflows-law.netlify.app/
- Three-minute page: https://hireflows-law.netlify.app/sit/

The Netlify project is `hireflows-law`. It does not update when this repository
changes. After editing either page, run `sh hireflows/build-site.sh OUTPUT_FOLDER`
and upload that folder to the project. The applicant form is not included.

Do not post the paper until `ENDPOINT` is set on the sit page. The QR code works,
but until then people who hand in an answer get no mark.
