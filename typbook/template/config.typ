#let default_lang = sys.inputs.at("default-lang", default: "en")
#let lang = sys.inputs.at("lang", default: default_lang)
#let goal = sys.inputs.at("goal", default: "publish")
#let languages = (
  "en": [English],
  // Other languages
)
#let tgt = sys.inputs.at("target", default: "html")
#let whole = int(tgt == "pdf")

// str: use in code blocks
#let todos = {
  (
    en: "untranslated",
  ).at(lang)
}
// content: use in other places
#let todo = text(
  fill: red,
  todos
)
// str: use in code blocks
#let todoupds(l) = {
  (
    en: "translation is outdated",
  ).at(lang)
} // content: use in other places
#let todoupd(l) = text(
  fill: orange,
  todoupds(l)
)

// content: use in other places
#let tr(default: todo, ..dict) = {
  let dict = dict.named()
  if true {
    for l in dict.keys() {
      assert(l in languages, message: "Language `"+l+"` is not supported yet")
    }
  }
  dict.at(
    lang,
    default: if default != todo and default != todos { default }
    else if goal == "publish" { dict.at(default_lang) }
    else { default }
  )
}

// str: use in code blocks
#let ts = tr.with(default: todos)

#let h1(it, offset: 0) = {
  if type(it) == dictionary {
    it = tr(..it)
  }
  if tgt == "pdf" {
    heading(it, depth: 1, offset: offset)
  } else {
    title(it)
  }
}

#import "@preview/typbook:0.1.0": insert-code

#let insert-code = insert-code.with(tgt: tgt)
