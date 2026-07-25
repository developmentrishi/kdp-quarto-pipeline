function Span(el)
  if el.classes:includes("dropcap") then
    if quarto.doc.is_format("pdf") then
      -- Extracts the letter and converts it to a LaTeX lettrine command for print
      local letter = pandoc.utils.stringify(el.content)
      return pandoc.RawInline("latex", "\\lettrine[lines=2]{" .. letter .. "}{}")
    end
  end
end