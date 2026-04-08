---
name: mcs-reader
description: Use this skill to extract text from specific pages of the 'Mathematics for Computer Science' textbook (mcs.pdf). Trigger it when a user asks for explanations of specific pages or sections from the course textbook.
---

# MCS Reader

This skill provides a way to read the 'Mathematics for Computer Science' textbook by page number using `pdftotext`.

## Workflow

1.  Identify the page range requested by the user.
2.  Use the `read_textbook.sh` script to extract the text.
3.  Synthesize the information to answer the user's question.

### Extracting Text

To read specific pages, run:

```bash
.agents/skills/mcs-reader/scripts/read_textbook.sh <start_page> [end_page]
```

Example: To read page 58 to 60:
```bash
.agents/skills/mcs-reader/scripts/read_textbook.sh 58 60
```

## Resources

- `scripts/read_textbook.sh`: Bash script to extract text from `materials/textbook/mcs.pdf`.
