#show: doc => thesis(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(firstnames)$
  firstnames: [$firstnames$],
$endif$
$if(lastnames)$
  lastnames: "$lastnames$",
$endif$
$if(thesisno)$
  thesisno: [$thesisno$],
$endif$
$if(phd)$
  phd: true,
$endif$
$if(department)$
  department: [$department$],
$endif$
$if(degreeyear)$
  degreeyear: [$degreeyear$],
$endif$
$if(supervisor)$
  supervisor: [$supervisor$],
$endif$
$if(secondreader)$
  secondreader: [$secondreader$],
$endif$
$if(examiner)$
  examiner: [$examiner$],
$endif$
$if(abstract)$
  abstract: [$abstract$],
$endif$
$if(dedication)$
  dedication: [$dedication$],
$endif$
$if(acknowledgements)$
  acknowledgements: [$acknowledgements$],
$endif$
$if(ai-statement-text)$
  ai-title: [$ai-statement-title$],
  ai-text: [$ai-statement-text$],
$endif$
$if(iheid-logo)$
  logo: "$iheid-logo$",
$else$
  logo: "iheid-logo.png",
$endif$
$if(secretariat-document)$
  secretariat-document: "$secretariat-document$",
$endif$
$if(toc-depth)$
  toc-depth: $toc-depth$,
$endif$
$if(lof)$
$else$
  lof: false,
$endif$
$if(lot)$
$else$
  lot: false,
$endif$
$if(draft)$
  draft: true,
$endif$
$if(section-numbering)$
  sectionnumbering: "$section-numbering$",
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
$if(mainfont)$
  font: ("$mainfont$",),
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
  doc,
)
