module.exports = grammar({
  name: "peeper_manifest",

  extras: ($) => [/\s/, $.comment],

  rules: {
    source_file: ($) => repeat($.item),

    item: ($) => choice($.section, $.pair),

    section: ($) =>
      seq(
        "[",
        field("name", $.section_name),
        "]",
      ),

    section_name: ($) => /[a-zA-Z_][a-zA-Z0-9_-]*/,

    pair: ($) =>
      seq(
        field("key", $.identifier),
        "=",
        field("value", choice(
          $.string,
          $.identifier,
        )),
      ),

    identifier: ($) => /[a-zA-Z0-9._:\/-]+/,

    string: ($) =>
      token(seq('"', repeat(choice(
        seq('\\', /./),
        /[^"\\]/
      )), '"')),

    comment: ($) => token(seq("#", /.*/)),
  },
});
