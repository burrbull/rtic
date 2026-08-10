#let default_lang = sys.inputs.at("default-lang", default: "en")
#let lang = sys.inputs.at("lang", default: default_lang)
#let goal = sys.inputs.at("goal", default: "publish")
#let languages = (
  "en": [English],
  //"de": [German],
  //"ja": [Japanese],
  //"ru": [Russian],
  //"uk": [Ukrainian],
  //"zh": [Chinese]
)
#let tgt = sys.inputs.at("target", default: "html")
#let whole = int(tgt == "pdf")

// str: use in code blocks
#let todos = {
  (
    en: "untranslated",
    de: "unübersetzt",
    ja: "未翻訳",
    ru: "не переведено",
    uk: "не перекладено",
    zh: "未翻译",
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
    de: "die Übersetzung ist veraltet",
    ja: "翻訳が古くなっています",
    ru: "перевод устарел",
    uk: "переклад застарів",
    zh: "翻译已过时",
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

#import "../../typbook/lib.typ" as typbook

#let h1(it) = {
  if type(it) == dictionary {
    it = tr(..it)
  }
  typbook.h1(it, tgt: tgt)
}

#let insert-code = typbook.insert-code.with(tgt: tgt)

#let include-code(path, lang: none, block: true, prefix: "", suffix: "", anchor: none, lines: none) = {
  if lang != none {
  } else if path.ends-with(".rs") {
    lang = "rust"
  } else if path.ends-with(".c") {
    lang = "c"
  } else if path.ends-with(".toml") {
    lang = "toml"
  } else if path.ends-with(".run") {
    lang = "txt"
  }
  let full_code = read(path)
  insert-code(
    prefix+full_code+suffix,
    lang: lang,
    block: block,
    anchor: anchor,
    lines: lines,
    offset: - prefix.matches("\n").len(),
    line-numbers: lang in ("c", "rust"),
  )
}
