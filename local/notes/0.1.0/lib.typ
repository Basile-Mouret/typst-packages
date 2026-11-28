// notes package: lecture notes layout + theorem environments.
// Usage: #import "@local/notes:0.1.0": *
//        #show: notes_template(course: ..., title: ..., author: ..., ...)

// Re-export the theorem environments
#import "@local/theorems:0.1.0": *

#let notes_template(
  course: "",
  title: "Title",
  author: "",
  date: "Date",
  professor: "Professor",
  lang: "en",
) = body => {
  set document(title: title, author: if author != "" { author } else { () })
  set text(lang: lang, size: 11pt)
  set par(justify: true)
  set heading(numbering: "I.1")
  set page(
    paper: "a4",
    margin: (x: 2.2cm, y: 2.5cm),
    numbering: "1 / 1",
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 9pt, fill: luma(110))
        course
        h(1fr)
        title
        v(-0.5em)
        line(length: 100%, stroke: 0.4pt + luma(190))
      }
    },
  )
  show heading.where(level: 1): it => {
    v(0.8em)
    it
    v(0.3em)
  }
  show: thmrules.with(qed-symbol: $square$)

  // Title block at the top of the first page
  align(center)[
    #if course != "" [
      #text(size: 10pt, fill: luma(100), tracking: 0.5pt, upper(course))
      #v(0.2em)
    ]
    #text(size: 20pt, weight: "bold", title)
    #v(0.1em)
    #if author != "" [
      #text(size: 12pt, author)
      #v(0.1em)
    ]
    #text(fill: luma(80))[#professor #h(0.4em) · #h(0.4em) #date]
  ]
  v(0.3em)
  line(length: 100%, stroke: 0.5pt + luma(160))
  v(0.8em)

  body
}
