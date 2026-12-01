# Markdown4D inside FMXBridge

This test document is rendered by **Markdown4D** directly on the FMX canvas.
There is no embedded browser or WebView involved.

[Markdown4D on GitHub](https://github.com/GDKsoftware/Markdown4D)

## Text formatting

Markdown supports **bold**, *italic*, ~~strikethrough~~, and `inline code`.
You can combine them, for example **bold with `code`** or *italic with a link*.

> This is a blockquote. It can contain several lines and nested content.
>
> The viewer also supports text selection and copying.

## GitHub Flavored Markdown

- [x] CommonMark parsing
- [x] Tables and task lists
- [x] Syntax-highlighted code
- [ ] Test the component in the target application

> [!NOTE]
> Remote images are disabled in this demo. Local image paths are restricted to
> the folder containing this Markdown document.

> [!TIP]
> Select text in the viewer. Use **COPY MARKDOWN** to copy the complete source.

## Table

| Feature | Status | Notes |
|:--|:--:|--:|
| Headings | OK | 1–6 |
| GFM tables | OK | Alignment supported |
| Task lists | OK | Checked and unchecked |
| Mermaid | OK | Native drawing |
| Math | OK | Uses the system math font |

## Code highlighting

```pascal
procedure ShowMarkdown(const Source: string);
begin
  Viewer.Markdown(Source);
  Viewer.Zoom(100);
end;
```

```json
{
  "component": "FMXBridge.Markdown",
  "renderer": "native FMX canvas",
  "browserRequired": false
}
```

## Mathematical formulas

Inline formula: $E = mc^2$.

$$
\int_0^\infty e^{-x^2} \, dx = \frac{\sqrt{\pi}}{2}
$$

## Mermaid diagram

```mermaid
flowchart LR
  A[Markdown source] --> B[Parser]
  B --> C[Layout engine]
  C --> D[FMX Canvas]
```

## Native chart

```json
{"type":"chart","data":{"type":"bar","data":{"labels":["Parse","Layout","Paint","Copy"],"datasets":[{"label":"Test coverage","data":[100,95,90,100],"backgroundColor":"#4E79A7"}]},"options":{"plugins":{"title":{"display":true,"text":"Markdown Viewer test"}},"scales":{"y":{"min":0,"max":100}}}}}
```

## Search and navigation

Use **FIND NEXT** and **PREVIOUS** to navigate occurrences of `Markdown4D`.
The viewer highlights all matches. **CLEAR MARKS** removes highlights and selection.

Links are delivered through the `OnLinkClick` callback. This demo displays the
selected URL in a message box rather than opening it automatically.

---

End of the initial document. Press **APPEND TEXT** to test incremental updates.
