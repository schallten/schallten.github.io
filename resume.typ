// resume.typ: single-column fresher CV for the Indian market.
//
// Structure follows the r/developersIndia guide and recruiter feedback:
// name, target role, contact, short summary, Technical Skills, Projects,
// Education. One page, single column, standard section titles, no columns.
//
// EDIT: only the `cv` dictionary below. Everything after it is layout.
//   *single asterisks* render bold (NOTE: **double** is a no-op here, the
//   markup() splitter below splits on "*" one char at a time), `mono` renders
//   in mono.
//
// BUILD: typst compile resume.typ        (writes resume.pdf next to this file)

#let cv = (
  name: "Abhinav",
  role: "Backend Engineer",

  contact: (
    (
      ("Bhubaneswar, India", ""),
      ("1899abhinav@gmail.com", "mailto:1899abhinav@gmail.com"),
    ),
    (
      ("github.com/schallten", "https://github.com/schallten"),
      ("LinkedIn", "https://www.linkedin.com/in/abhinav-592907335"),
    ),
  ),

  summary: "Third-year BTech CS student at KIIT building backend and networked projects in Go and Python: a mail server written from the RFC specifications, a service that provisions temporary Docker dev environments, and the positioning backend for a Wi-Fi indoor location system.",

  sections: (
    (
      title: "Technical Skills",
      groups: (
        ("Languages", ("Go", "Python", "JavaScript", "C++", "Java", "Gleam")),
        ("Backend and Tools", ("Docker", "FastAPI", "SQLite", "Linux", "Git", "WebSockets")),
        ("Frontend", ("React",)),
        ("Spoken", ("English (Proficient)", "Hindi (Native)")),
      ),
    ),
    (
      title: "Projects",
      entries: (
        (
          title: "Mail server",
          href: "https://github.com/schallten/tinyMail",
          meta: ("Go", "TCP"),
          date: "08/2026",
          bullets: (
            "Implemented SMTP (RFC 5321) and POP3 (RFC 1939) from the specifications: *16 protocol commands*, all 9 that POP3 requires, with zero dependencies; tested with Thunderbird",
            "Stores mail as `.eml` in RFC 2822 format, written crash-safely *(temp file, fsync, rename)*, so a crash leaves no partial file; per-user mailboxes, 8-char SHA256 filenames",
          ),
        ),
        (
          title: "TempDev - temporary cloud dev environments",
          href: "https://github.com/schallten/container-provider",
          meta: ("Go", "Docker", "WebSockets", "Cloudflared"),
          date: "05/2026 - 06/2026",
          bullets: (
            "Self-hosted service provisioning isolated Docker containers with a browser terminal over WebSocket, per-environment SSH keys, and a public HTTPS URL via Cloudflare tunnel",
            "Caps each container at 512 MB RAM, 0.5 CPU and 64 processes, runs non-root, and blocks cloud metadata endpoints; benchmarked at *~400 ms* per container, 20 in *~1.6 s*",
          ),
        ),
        (
          title: "Wi-Fi indoor positioning - backend (team project)",
          href: "https://github.com/Raunderz/ibnIPS",
          meta: ("Gleam", "Erlang", "SQLite", "Turso"),
          date: "07/2026 - present",
          bullets: (
            "Sole backend author: per-room Wi-Fi signal statistics (running mean and variance) with confidence-scored room matching, Gleam on Erlang/BEAM; identifies the room from phone scans, with no GPS or extra hardware",
            "JWT access-code auth and SQLite locally with Turso/libSQL in the cloud behind one interface, plus rate limiting; 76 automated tests",
          ),
        ),
        (
          title: "PMG - version control experiment",
          href: "https://github.com/schallten/pmg",
          meta: ("Go", "FastAPI", "React"),
          date: "10/2025 - 12/2025",
          bullets: (
            "Built a Git-like version control system - Go CLI, FastAPI/React repo dashboard, Python web IDE - *4 components*, *6,521 lines* over 40 files, SHA256 content hashing",
            "Kept history linear - with no branching, push/pull reconciles per-file SHA256 hashes against the server, so no merge algorithm is needed; trade-off documented in README",
          ),
        ),
      ),
    ),
    (
      title: "Education",
      entries: (
        (
          title: "Kalinga Institute of Industrial Technology (KIIT)",
          meta: ("BTech, Computer Science and System Engineering", "Bhubaneswar, Odisha, India"),
          date: "08/2024 - 06/2028",
        ),
      ),
    ),
  ),
)

// ─── layout ──────────────────────────────────────────────────────────────────

// All text colours clear WCAG AA (>=4.5:1) on white: ink 18.4, body 15.1,
// accent 8.8, muted 7.9. `faint` (2.6) is decorative only: rules, separators.
#let ink = rgb("#12141a")
#let body = rgb("#23262d")
#let muted = rgb("#4b5161")
#let faint = rgb("#9aa0ad")
#let accent = rgb("#2d4a7c")
#let rule = rgb("#b6bbc6")

// *single-asterisk* bold and `mono` markup, written inline in the data strings
// (double asterisks silently do NOT bold - see markup() below)
#let markup(t) = {
  let out = ()
  for (i, seg) in t.split("*").enumerate() {
    out.push(if calc.even(i) { seg } else { strong(seg) })
  }
  out.join()
}

#let parse(t) = {
  let out = ()
  for (i, seg) in t.split("`").enumerate() {
    if calc.even(i) {
      out.push(markup(seg))
    } else {
      out.push(text(font: "IBM Plex Mono", size: 0.86em, fill: body, seg))
    }
  }
  out.join()
}

// Print-readable version of an href, so a paper copy still shows where to look
#let slug(href) = {
  let s = href.trim("/")
  if "://" in s { s = s.split("://").at(1) }
  if s.starts-with("www.") { s = s.slice(3) }
  s
}

#set document(title: cv.name + " - Resume", author: cv.name)
#set page(
  paper: "a4",
  margin: (top: 15mm, bottom: 12mm, left: 22mm, right: 22mm),
)
#set text(font: "Inter", size: 10.4pt, fill: body, tracking: -0.004em)
#set par(justify: false, leading: 0.94em)
#set list(
  marker: text(size: 7.6pt, fill: muted)[•],
  indent: 0pt,
  body-indent: 11.5pt,
  spacing: 4.6pt,
)

#let section(title) = block(above: 13pt, below: 8pt, width: 100%)[
  #block(above: 0pt, below: 4pt, width: 100%)[
    #text(weight: 650, size: 10.5pt, fill: ink, tracking: 0.01em)[#title]
    #box(width: 1fr)
    #line(length: 100%, stroke: 1pt + rule)
  ]
]

#let entry-title(e) = {
  if "href" in e {
    link(e.href)[#text(weight: 600, size: 12.6pt, fill: accent)[#e.title]]
  } else {
    text(weight: 600, size: 12.6pt, fill: ink)[#e.title]
  }
}

#let entry(e) = block(above: 0pt, below: 12.5pt, width: 100%, breakable: false)[
  #block(above: 0pt, below: 5pt, width: 100%)[
    #entry-title(e)
    #box(width: 1fr)[
      #align(right)[#text(font: "IBM Plex Mono", size: 8.4pt, fill: muted)[#e.date]]
    ]
  ]
  #if "meta" in e [
    #block(above: 0pt, below: 0pt, width: 100%)[
      #text(size: 9.5pt, fill: muted)[#e.meta.join("  ·  ")]
      #box(width: 1fr)[
        #align(right)[
          #if "href" in e [
            #text(font: "IBM Plex Mono", size: 8.4pt, fill: muted)[#slug(e.href)]
          ]
        ]
      ]
    ]
  ]
  #if "bullets" in e [
    #v(6pt)
    #list(..e.bullets.map(b => parse(b)))
  ]
]

// A skill row is label + values in ONE paragraph, padded with a measured
// spacer so every value starts at the same x. A grid would align just as
// well but extract column-major, which breaks the label/value pairing in
// ATS parsers -- this file deliberately avoids columns and tables.
#let skill-row(label, values) = block(above: 0pt, below: 5.5pt, width: 100%)[
  #let lbl = text(weight: 600, size: 10.4pt, fill: ink)[#label]
  #context [
    #lbl
    #box(width: 44mm - measure(lbl).width)
    #text(size: 10.4pt, fill: body)[#values.join("  ·  ")]
  ]
]

#let links(items) = block(above: 0pt, below: 0pt, width: 100%)[
  #set text(size: 9.4pt, fill: body)
  #for (i, it) in items.enumerate() [
    #if i > 0 [#text(fill: faint)[  ·  ]]
    #link(it.at(1))[#text(weight: 550, fill: accent)[#it.at(0)]]
  ]
]

#let compact(c) = block(above: 0pt, below: 4.5pt, width: 100%, breakable: false)[
  #text(weight: 600, size: 9.4pt, fill: accent)[
    #link(c.href)[#c.title]
  ]
  #h(4pt)
  #text(size: 9.4pt, fill: body)[#parse(c.desc)]
  #h(4pt)
  #text(size: 8.5pt, fill: muted)[#c.meta.join(" · ")]
]

// ─── document ─────────────────────────────────────────────────────────────────

#block[#text(size: 25pt, weight: 700, tracking: -0.024em, fill: ink)[#cv.name]]
#v(1pt)
#block[#text(size: 10.6pt, weight: 550, fill: accent)[#cv.role]]
#v(6pt)
#for row in cv.contact [
  #block[
    #set text(font: "IBM Plex Mono", size: 8.8pt, fill: muted)
    #for (i, c) in row.enumerate() [
      #if i > 0 [#text(fill: faint)[  |  ]]
      #if c.at(1) == "" [#c.at(0)] else [#link(c.at(1))[#c.at(0)]]
    ]
  ]
]
#v(9pt)
#line(length: 100%, stroke: 1pt + rule)
#v(9pt)
#block[#parse(cv.summary)]

#for s in cv.sections [
  #section(s.title)
  #if "entries" in s [
    #for e in s.entries [#entry(e)]
  ]
  #if "groups" in s [
    #for g in s.groups [#skill-row(g.at(0), g.at(1))]
  ]
  #if "links" in s [
    #links(s.links)
  ]
  #if "compact" in s [
    #for c in s.compact [#compact(c)]
  ]
]