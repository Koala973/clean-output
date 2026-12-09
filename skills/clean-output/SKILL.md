---
name: clean-output
description: >-
  Cross-platform skill for clean, direct output and pre-delivery noise removal.
  Use when designing or editing web UIs, writing incident or vulnerability reports,
  drafting policies, specs, code, or replies to eliminate taglines, secondary badges,
  defensive labels, parenthetical title suffixes, unrequested draft version numbers,
  and explanatory helper text.
---

# Clean Output

Write and design every deliverable as directly as a human author would. Keep only what the reader actually needs.

## Default Prohibitions

Never add the following unless explicitly requested:

- Taglines, slogans, welcome subtitles, or decorative lead-ins
- Safety banners, defensive labels, status badges, or secondary tags
- Parenthetical suffixes on titles, sections, or items for versions, dates, scope limits, sensitivity tiers, or positioning
- Explanatory helper text, inline usage hints, disclaimer notes, or filler transitions
- Arbitrary version numbers on a first draft

## Rules by Deliverable Type

Apply the matching branch directly without loosening the baseline.

### Web Pages and UI

Keep goals, architecture, design, and implementation simple. Cut slogans, explanatory subtitles, secondary badges, and helper hints. Make the interface obvious through hierarchy, spacing, grouping, and the controls themselves. Every change should improve user experience, developer maintainability, and agent ergonomics without breaking existing behavior—never add human-facing clutter to help machines parse a page.

### Incident, Security, and Analysis Reports

Write the subject directly in the title with no safety slogans, defensive tags, or parenthetical suffixes. Do not invent a version number on the first report. State essential facts—time range, scope, environment, and unverified boundaries—once inside the opening or body prose. Do not repeat disclaimers or insert reader guidance notes.

### Policies and Formal Documents

Keep section and attachment titles free of parenthetical subtitles or slogans. Write complete, natural prose instead of bold-label-plus-colon lists. Do not annotate hyperlinks with medium descriptions such as "click to open online doc". Place formal identifiers or version fields only in fixed template slots when required by an explicit document standard.

### Code and Replies

Let clear naming and straightforward structure explain the code. Avoid comments that restate what the code already says, and never add unrequested switches, fallback layers, or extra steps. Give conclusions, facts, and concrete changes directly without pleasantries, disclaimers, or emphasis on how important something is.

## Pre-Delivery Cut Check

Before finishing any UI, document, report, or reply, run four passes:

1. **Strip title and item tails**: Remove all parenthetical suffixes, defensive labels, slogans, and unrequested version tags.
2. **Strip badges and hints**: Remove helper copy, secondary pills, margin notes, and self-protective disclaimers.
3. **Run the cover test**: Mentally cover each remaining tag, bracket, or explanatory line. If the reader still understands without it, delete it. If the reader cannot understand without it, do not add helper text—fix the layout, title, or main sentence instead.
4. **Verify exceptions**: Keep an item only if the user explicitly asked for it or an active specialized template strictly requires that exact field.
