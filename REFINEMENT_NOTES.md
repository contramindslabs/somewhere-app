# Somewhere Home Screen — Refinement Notes

## Before vs After

### 1. Currently Reading Section

**Before:** Raised card with 12pt corner radius, stroke border, elevated background (cardElevated in dark), "..." accent. Felt like a featured widget.

**After:** Flattened. Same background as page. Subtle dividers above and below. No border, no shadow, no corner radius. Removed "..." (reduced accent usage). Content integrated into document flow.

---

### 2. Typography

**Before:** Section titles medium weight. Reading titles medium. Metadata 13–15pt. Slight UI emphasis.

**After:** All weights regular. Section titles 13pt regular. Reading titles 17pt regular. Metadata 12pt (metadataQuiet) for author, type, timestamps. Reads like print.

---

### 3. Activity Signaling

**Before:** Dot indicator next to "Yesterday" / "Tuesday" for recently active items. Introduced subtle urgency.

**After:** Dots removed. Dates displayed plainly: "Yesterday", "Wednesday", "5 Feb". No behavioral cues.

---

### 4. Floating Mic Button

**Before:** 56pt, stroke 1pt at 0.4 opacity, shadow 0.06/8pt. Felt like a utility CTA.

**After:** 54pt, stroke 0.75pt. Shadow reduced to 0.03/4pt. Soft Charcoal stroke (0.5 opacity light; divider grey dark). Paper White fill (light); cardElevated fill (dark). Icon slightly smaller. Feels like a threshold.

---

### 5. Whitespace

**Before:** 28pt between Currently Reading and Library. 12pt vertical padding per library row.

**After:** 44pt between sections. 18pt vertical padding per row. 120pt bottom padding before FAB. Screen breathes more.

---

### 6. Language

**Before:** "Your Library"

**After:** "Reading Archive" — ledger of attention, not catalog.

---

### 7. Minutes

**Before:** "132 min"

**After:** "132 minutes" — full word, subtle identity reinforcement without verbosity.

---

### 8. Dark Mode

**Before:** Secondary text 9A9895. Mic used page background.

**After:** Secondary text A8A5A0 (warmer). Mic fill: cardElevated (grounded). Stroke: divider grey. Icon: warm off-white. No bright accents.

---

## Design Critique (Post-Refinement)

1. **Reading tracker?** No. Time is contextual metadata, not a performance metric. No streaks, dots, or urgency.

2. **Thinking archive?** Yes. "Reading Archive" and "minutes" frame it as a record of attention, not productivity.

3. **Visual competition?** Minimal. No single element shouts. Typography is even; mic recedes.

4. **Unnecessary emphasis?** None. Removed dots, flattened card, softened type.

5. **Native to iOS?** Yes. SF Pro, system patterns, standard sheet. No custom chrome.

6. **Calm?** Yes. Whitespace dominates. Document-like. Button waits quietly.

---

## Remaining Tension Areas

- **"..." on Currently Reading:** Removed to reduce accent and card energy. If tappability needs signaling, consider a very subtle chevron or rely on row affordance alone.

- **RecordingSheet title:** "What are you thinking about?" is direct. Could test "Choose what to think about" for a softer tone, but current is clear.

- **Dark mode mic:** Uses cardElevated fill to avoid glowing. Slightly different from light-mode Paper White. Acceptable trade for "grounded" feel.
