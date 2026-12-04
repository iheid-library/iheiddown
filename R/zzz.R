.onAttach <- function(libname, pkgname) {
  packageStartupMessage(
    cli::format_inline("{.pkg {pkgname}} for IHEID, version ",
                       "{utils::packageVersion(pkgname)}")
  )
}
