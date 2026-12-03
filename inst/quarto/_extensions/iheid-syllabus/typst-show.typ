#show: doc => syllabus(
$if(title)$
  title: [$title$],
$endif$
$if(program)$
  program: [$program$],
$endif$
$if(year)$
  year: [$year$],
$endif$
$if(code)$
  code: [$code$],
$endif$
$if(semester)$
  semester: [$semester$],
$endif$
$if(credits)$
  credits: [$credits$],
$endif$
$if(description)$
  description: [$description$],
$endif$
$if(prof)$
  prof: [$prof$],
$endif$
$if(prof-email)$
  prof-email: [$prof-email$],
$endif$
$if(location)$
  location: [$location$],
$endif$
$if(prof-office-hours)$
  prof-office-hours: [$prof-office-hours$],
$endif$
$if(ta)$
  ta: [$ta$],
$endif$
$if(ta-email)$
  ta-email: [$ta-email$],
$endif$
$if(ta-office-hours)$
  ta-office-hours: [$ta-office-hours$],
$endif$
$if(aims)$
  aims: [$aims$],
$endif$
$if(structure)$
  structure: [$structure$],
$endif$
$if(materials)$
  materials: [$materials$],
$endif$
$if(evaluation)$
  evaluation: [$evaluation$],
$endif$
$if(policies)$
  policies: [$policies$],
$endif$
$if(bibimport)$
  bibimport: [$bibimport$],
$endif$
$if(draft)$
  draft: true,
$endif$
$if(iheid-logo)$
  logo: "$iheid-logo$",
$else$
  logo: "iheid-logo.png",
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
