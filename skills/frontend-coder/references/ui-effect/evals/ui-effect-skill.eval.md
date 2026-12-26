# Eval Spec — `ui-effect-skill`

Binary acceptance checks and golden cases for verifying that `ui-effect-skill` applies the `ui-effect-skill.md` source of truth faithfully.

```json
{
  "skill": "ui-effect-skill",
  "run": "echo 'manual/llm-eval' > {output}",
  "criteria": [
    {
      "id": "cites-source-effect",
      "text": "Output names at least one exact effect, loader, or scroll effect from the ui-effect-skill.md catalog",
      "type": "llm-judge"
    },
    {
      "id": "respects-specified-timing",
      "text": "When an effect has a specified timing in ui-effect-skill.md (e.g. 270ms, 350ms, 400ms, 470ms, 500ms, 600ms, 633ms, 760ms, 767ms, 800ms), output uses that exact timing",
      "type": "llm-judge"
    },
    {
      "id": "respects-frequency-of-use",
      "text": "High-frequency controls (100+ times/day) are kept instant rather than over-animated",
      "type": "llm-judge"
    },
    {
      "id": "reduced-motion-guard",
      "text": "Generated CSS or motion code includes prefers-reduced-motion: reduce handling",
      "type": "command",
      "cmd": "grep -q 'prefers-reduced-motion' {output}"
    },
    {
      "id": "no-project-bleed",
      "text": "Output does not import unrelated PDFpack component names or hardcoded brand colors unless the user asked for them",
      "type": "llm-judge"
    }
  ],
  "golden": [
    {
      "id": "case-1",
      "input": "golden/case-1/input.md",
      "expected": null,
      "split": "val",
      "expected_status": "pending-first-green"
    },
    {
      "id": "case-2",
      "input": "golden/case-2/input.md",
      "expected": null,
      "split": "val",
      "expected_status": "pending-first-green"
    },
    {
      "id": "case-3",
      "input": "golden/case-3/input.md",
      "expected": null,
      "split": "val",
      "expected_status": "pending-first-green"
    }
  ]
}
```
