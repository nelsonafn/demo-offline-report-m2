# QuIIN Report Template
QuIIN default report template


## How to Compile Correctly with Glossaries

This template uses the `glossaries` package to generate the "LIST OF ABBREVIATIONS AND ACRONYMS". To ensure the list appears correctly in the PDF, you need to run the command below after the first compilation of the main file:

```sh
makeglossaries main
```

After that, compile again with `pdflatex`, `xelatex`, or `lualatex` to update the PDF.

### Automatic Compilation

To avoid running the above command manually, it is recommended to:

- Use the `latexmk` command:
    ```sh
    latexmk -pdf main.tex
    ```
    `latexmk` automatically detects when `makeglossaries` needs to be run.

- Configure your editor (VS Code) to include the `makeglossaries` step in the build recipe.
  - Open the command palette (Ctrl+Shift+P), search for "LaTeX Workshop: Recipes".
  - Use the latexmk recipe, which automatically runs makeglossaries if your project uses glossaries.
  - If not, you can customize your build recipe in .vscode/settings.json:


```json
"latex-workshop.latex.recipes": [
  {
    "name": "latexmk with glossaries",
    "tools": [
      "latexmk",
      "glossaries"
    ]
  }
],
"latex-workshop.latex.tools": [
  {
    "name": "glossaries",
    "command": "makeglossaries",
    "args": [
      "%DOC%"
    ]
  }
]
```

### Summary of Steps

1. Compile the project normally (`pdflatex main.tex`).
2. Run `makeglossaries main`.
3. Compile again (`pdflatex main.tex`).
4. For automation, use `latexmk -pdf main.tex` or configure your editor to do this automatically.

