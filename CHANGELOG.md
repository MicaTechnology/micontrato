## [Unreleased]

## [1.2.5] - 2026-12-09

- Fix: 1.2.4 only corrected image clauses of the body. An image clause of the header (the key
  points page) was still wrapped in the fixed full-sheet height and kept leaving the blank band
  at the top of the next PDF page. Both now render through `render_image_clause`: the image
  takes its own height and is followed by a page break.

## [1.2.4] - 2026-12-08

- An image clause takes the height of its image instead of a fixed full-sheet height
  (`355.6mm`), which was taller than the printable area and left a blank band at the top of the
  next PDF page. It still gets a page of its own: a page break follows it unless the next clause
  already is one.

## [1.2.3] - 2026-12-02

- The CPS signature block prints the provider's label, signature line, representative email
  and subtitle from the `mica` signature participant (`title`, `signature_line`, `email`,
  `subtitle`), falling back to Mica's: a white-label company signs as itself.
- `hide_when_blank` also hides a zero amount and the "N/A" placeholder
  (`empty_value?`, `cover_field_hidden?`).

## [1.2.2] - 2026-11-10

- An image clause spans the document width (`width: 100%`) instead of printing at its natural
  size: a small upload (the key points page) no longer sits small and off-centre on its page.

## [1.2.1] - 2026-10-29

- Fix: `template_field?` raised `NameError` (`DisplayTemplate::DATA_TYPE_TEMPLATE`) on every cover
  field, since the constant lived in `FieldHelper` and was out of the mixin's lexical scope. The
  constant now lives in `DisplayTemplate`; `FieldHelper::DATA_TYPE_TEMPLATE` still resolves.

## [1.2.0] - 2026-10-28

- Every cover value prints in capitals (static text, resolved values, table rows), as the
  Google-Docs contracts do; a value whose `data_type` is `email`, or that is an email address,
  keeps its case. The editable `raw_value` the host apps keep is not affected.
- The signer name under each signature line prints in capitals; email and phone as given.
- `data_type: "template"` with `display_format`: a row prints free text with `{{ value }}` /
  `{{ some.path }}` tokens resolved from the rent, each with an optional `| formatter` (the data
  types, plus `amount` and `words` for the two halves of a currency, now exposed as
  `SpanishAmountInWords.money_amount` / `.money_words`).
- `data_type: "table"` and `rows` (1.1.0) are gone: a summary with fixed rows is a cover section of
  static fields.

## [1.1.0] - 2026-10-16

Parity of the inhouse contract document with the Google-Docs one:

- Cover values are formatted by `data_type` first (`boolean`, `date`, `currency`), falling back to the
  label-based rules templates without a `data_type` rely on. Booleans always print `Sí` / `No`
  (never `true`).
- Currency values print the amount in words: `$6,300 MXN (SEIS MIL TRESCIENTOS PESOS MEXICANOS)`
  (`Micontrato::Helpers::SpanishAmountInWords`). The label rule also covers `RENTAS ADELANTADAS`.
- `FORMA DE PAGO` no longer title-cases unknown values: a document-ready text (payment destination
  block with bank data) passes through, and cover values keep their line breaks (`white-space: pre-line`).
- Cover fields accept `hide_when_blank: true`: the row is dropped when its value is blank (e.g.
  rentas adelantadas when none were requested).
- Cover fields accept `data_type: "table"` with static `rows: [[first, second], ...]`: the rows share
  the label cell (the overdue-interest summary by day ranges).
- `HtmlGenerator.new(..., signature_participants:)` takes the resolved signers per role (`tenant`,
  `landlord`, `guarantor`, `client`, `mica`) with `name`, `email`, `phone`, `role`; the signature
  blocks print name, email and phone under each line, and a legal representative / attorney prints
  in place of the party they sign for. Without it the blocks fall back to the names read from the rent.

## [1.0.1]

- `spanish_ordinal` computed for any position up to 99.

## [1.0.0]

- Image cover elements.

## [0.1.0] - 2025-12-19

- Initial release
