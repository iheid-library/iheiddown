#show: doc => poster(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
    (name: [$it.name.literal$],
     affiliation: $if(it.affiliations)$$for(it.affiliations/first)$$it.number$$endfor$$else$none$endif$),
$endfor$
  ),
$endif$
$if(affiliations)$
  affiliations: (
$for(affiliations)$
    [$it.name$],
$endfor$
  ),
$endif$
$if(main-findings)$
  main-findings: (
$for(main-findings)$
    [$main-findings$],
$endfor$
  ),
$endif$
$if(poster-layout)$
  layout: "$poster-layout$",
$endif$
$if(papersize)$
  paper: "$papersize$",
$endif$
$if(poster-columns)$
  columns: $poster-columns$,
$endif$
$if(iheid-logo)$
  logo: "$iheid-logo$",
$else$
  logo: "iheid-logo.png",
$endif$
$if(mainfont)$
  font: ("$mainfont$",),
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
  doc,
)
