// Mise en page des notes de cours
#let notes_template(
  course: "",
  title: "Title",
  date: "Date",
  professor: "Professor",
) = body => {
  set document(title: title)
  set text(lang: "fr", size: 11pt)
  set par(justify: true)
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

  // Bloc de titre en haut de la première page
  align(center)[
    #if course != "" [
      #text(size: 10pt, fill: luma(100), tracking: 0.5pt, upper(course))
      #v(0.2em)
    ]
    #text(size: 20pt, weight: "bold", title)
    #v(0.1em)
    #text(fill: luma(80))[#professor #h(0.4em) · #h(0.4em) #date]
  ]
  v(0.3em)
  line(length: 100%, stroke: 0.5pt + luma(160))
  v(0.8em)

  body
}
