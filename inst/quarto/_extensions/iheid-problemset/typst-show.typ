#show: doc => problemset(
$if(title)$
  title: [$title$],
$endif$
$if(course)$
  course: [$course$],
$endif$
$if(by-author)$
  authors: ($for(by-author)$[$it.name.literal$], $endfor$),
$endif$
$if(date)$
  date: [$date$],
$endif$
$if(accent-color)$
  accent: rgb("$accent-color$"),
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
