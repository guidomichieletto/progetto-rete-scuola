#set text(lang: "it")

#set document(
  title: "Progetto di rete: Scuola media \"L'isola che non c'è\"",
  author: "Guido Michieletto"
)

#set page(header: context {
  if counter(page).get().first() > 1 [
    Progetto di rete: Scuola media "L'isola che non c'è"
    #h(1fr)
    Guido Michieletto
  ]
}
)

#set par(
  justify: true,
)

#let title-page(title:[], body) = {
  set page(margin: (top: 1.5in, rest: 2in))
  set text(size: 14pt)
  set heading(numbering: "1.1.1")
  line(start: (0%, 0%), end: (8.5in, 0%), stroke: (thickness: 2pt))
  align(horizon + left)[
    #image("img/zlogo.png", width: 2in)
    #v(0.5em)
    #text(size: 24pt, title)\
    #v(1em)
    Guido Michieletto
    #v(0.5em)
    5^IB
    #v(2em)
  ]
  
  align(bottom + left)[#datetime.today().display("[day]/[month]/[year]")]
  pagebreak()
  set page(fill: none, margin: auto)
  align(horizon, outline(indent: auto))
  pagebreak()
  body
}

#show: body => title-page(
  title: [Progetto di rete: Scuola media "L'isola che non c'è"],
  body
)

#set page(
  footer: context [
    #h(1fr)
    #counter(page).display("1")
  ]
)

#include("capts/intro.typ")
#include("capts/rete_fisica.typ")
#include("capts/rete_logica.typ")
#include("capts/gateway.typ")
#include("capts/servizi_rete.typ")
#include("capts/servizi_pubblici.typ")
#include("capts/attachments.typ")