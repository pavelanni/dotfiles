# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with projects in this home directory.

## Markdown rules

**CRITICAL**: All Markdown documents MUST comply with CommonMark and GitHub Flavored Markdown specifications. Follow markdownlint rules strictly.

### Heading rules

1. Use Sentence case instead of Title Case (capitalize only the first word)
1. Don't use numbers in headings
1. Add blank line before AND after every heading
1. Example:

   ```markdown
   ## Previous section

   ### My heading

   Content starts here.
   ```

### Code block rules

1. ALWAYS use fenced code blocks (```) instead of indented code blocks
1. ALWAYS specify language after opening fence (e.g., ```go, ```bash, ```markdown)
1. If language is unknown, use ```none or ```text
1. Add blank line before AND after every code block
1. Example:

   ```markdown
   Paragraph before code.

   ```go
   func main() {
       fmt.Println("Hello")
   }
   ```

   Paragraph after code.
   ```

### List rules

1. Use `-` (dash) for unordered lists, never `*` or `+`
1. Use `1.` for ALL items in ordered lists (never 2., 3., 4.)
1. Use 2 spaces for nested list indentation
1. Add blank line before AND after every list
1. Add 1 space after list marker (e.g., `- item`, `1. item`)
1. Example:

   ```markdown
   Paragraph before list.

   1. First item
   1. Second item
   1. Third item

   Paragraph after list.
   ```

### Line length

1. Keep lines under 120 characters when possible
1. Long URLs and code snippets are exceptions
1. Break long paragraphs into multiple lines

### Emphasis and inline code

1. Use `**bold**` for strong emphasis
1. Use `*italic*` for emphasis
1. Use `` `backticks` `` for inline code

### Links

1. Use reference-style links for repeated URLs
1. Use inline links for one-off references
1. Example:

   ```markdown
   See [documentation][docs] for details.

   [docs]: https://example.com
   ```

### CRITICAL FORMATTING CHECKLIST

Before completing any Markdown document, verify:

- [ ] Blank line before every heading
- [ ] Blank line after every heading
- [ ] Blank line before every code block
- [ ] Blank line after every code block
- [ ] Blank line before every list
- [ ] Blank line after every list
- [ ] Language specified for all code blocks
- [ ] Ordered lists use `1.` for all items
- [ ] Unordered lists use `-` (dash)
- [ ] Lines under 120 characters (except URLs/code)

## Special: .specify templates

When working with `/specify` workflow templates (`.specify/templates/*.md`):

1. **ALWAYS** follow the same Markdown rules above
1. **VERIFY** templates with `markdownlint-cli2 .specify/templates/*.md` before committing
1. **FIX** templates using `fix-specify-templates.sh` if needed (script in `~/bin/`)
1. **REFERENCE** compliant templates from existing projects before creating new ones

Templates are the source of generated documents - they MUST be compliant to produce compliant output.
