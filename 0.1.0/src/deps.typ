#import "@preview/touying:0.8.1": *
#import themes.metropolis: *
// styles
#import "@preview/codly:2.0.0" as codly-pkg
#let codly = codly-pkg.new
#let codly-line-set = codly-pkg.line-set_
// utils
#import "@preview/theorion:0.6.0": *

#let default-info = toml("config/info.toml").default
#let default-names = toml("config/names.toml")
#let default-styles = toml("config/styles.toml")

#let bgsky = "config/sky.png"
#let bghexagon = "config/hexagon.png"
#let bgbook = "config/book.png"
#let bgyellowish = "config/yellowish.png"
