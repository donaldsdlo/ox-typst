#let _ = ```typ
exec typst c "$0" --root "$(readlink -f "$0" | xargs dirname)/./" --input "file-6"=/"black.png" --input "file-5"=/"black.png" --input "file-4"=/"black.png" --input "file-3"=/"black.png" --input "file-2"=/"black.png" --input "file-1"=/"black.png" --input "file-0"=/"black.png"
⁠```
#set text(lang: "en")
#show link: set text(fill: blue, weight: 700)
#show link: underline
#outline()
#set heading(numbering: "1.")
#heading(level: 1)[Image Size] #label("org0000017")
The size of an inline image can be controlled through the \u{60}\u{23}\u{2b}attr#sub[typst]:\u{27}
affiliated keyword.  Its attributes end up as named arguments of the Typst
\u{60}image\u{60} function.
#heading(level: 2)[Width and Height] #label("org0000001")
Both attributes accept every value Typst understands for \u{60}width\u{60} and \u{60}height\u{60}.

#figure([#image(sys.inputs.file-0, width: 8cm, height: 6cm)]) #label("org0000000")
#heading(level: 2)[Width Only] #label("org0000005")
#figure([#image(sys.inputs.file-1, width: 5cm)]) #label("org0000004")
#heading(level: 2)[Relative Sizes] #label("org000000a")
Instead of an absolute length, a percentage can be used.

#figure([#image(sys.inputs.file-2, width: 90%)]) #label("org0000008")

#figure([#image(sys.inputs.file-3, width: 50%, height: 12pt)]) #label("org0000009")
#heading(level: 2)[Caption and Reference] #label("org000000f")
Size attributes are combined with a caption and a reference to the figure.

#figure([#image(sys.inputs.file-4, width: 4cm)], caption: [Black rectangle resized to four centimeters.]) #label("org000000d")

See #ref(label("org000000d")).
#heading(level: 2)[Unsupported Values] #label("org0000014")
Values that are neither a Typst length nor a relative length (like the LaTeX
width below) are ignored.  Valid attributes next to an invalid one are kept.

#figure([#image(sys.inputs.file-5)]) #label("org0000012")

#figure([#image(sys.inputs.file-6, width: 4cm)]) #label("org0000013")
