# Compilation & Ablation Pruning Reference

Use this guide in **Phase 3** so `dialectic-rsi` compiles high-rigor scholarly prose without requiring external style skills.

---

## 1. Compilation Principles (`draft_compiled.md`)

1. **One Move Per Sentence**: Each sentence advances a premise, supplies a warrant, states a distinction, engages a steelman objection, or draws an inference. Avoid multi-clause throat-clearing.
2. **Direct Openings**: Start on the exact conceptual puzzle, textual conflict, or explanatory stake. Ban generic openers (`"Throughout history..."`, `"In recent decades..."`, `"This essay will argue in three parts..."`).
3. **Organic Dialectical Integration**: Place the strongest Round 1/2 Prosecutor strike at the exact structural joint where a sharp reader would raise it, then pivot through the winning Defender distinction.
4. **Zero Defensive Hedging**: Do not re-introduce soft escapes (`"to some extent"`, `"arguably"`, `"in many ways"`, `"it is worth noting that"`) that were penalized in the Arena. Qualify scope with exact conditions, not vagueness.
5. **Natural Rhythmic Variation**: Vary sentence and paragraph lengths according to argumentative weight rather than repeating uniform 5-sentence templates.
6. **Verified Sources Only**: Every quotation, page reference, and attribution must trace back to Phase 2 grounded entries in `survivor_tree.md` or carry an explicit `[INSERT SOURCE: ...]` marker.

---

## 2. Subtraction-Only Ablation Pass (`final_essay.md`)

You are **forbidden** from adding new caveats, filler transitions, or decorative rhetoric during ablation.

### Sentence-Level Ablation Test
Inspect every sentence in `draft_compiled.md`:
> *"If I delete this sentence, does `survivor_tree.md` lose a premise, warrant, objection, qualification, or inferential step?"*

- **NO** -> Delete it, or fuse its single non-redundant phrase into an adjacent sentence.
- **YES** -> Keep the full inferential step intact. Tighten packaging only; never strip away a warrant so that an argued claim degrades into a bare assertion.

### Common Targets to Cut
- Announcement meta-talk (`"Having shown X, I now turn to Y"`, `"This reinforces rather than weakens my thesis"`).
- Restated conclusions that repeat the previous paragraph without adding a new inferential link.
- Empty intensifiers (`"deeply"`, `"fundamentally"`, `"crucially"`, `"profoundly"`).
- Redundant synonym pairs (`"clear and evident"`, `"complex and multifaceted"`).

### Post-Ablation Completeness Check
Before finalizing `final_essay.md`, verify:
- [ ] Every node `[P1..Pn]`, `[C]`, and integrated steelman turn from `survivor_tree.md` is present.
- [ ] Total word count satisfies the budget and any section ratio specified in `brief.md`.
- [ ] Zero unverified citations or silent changes to verified quotations.
- [ ] Ablation stats (`compiled words -> final words`, `% trimmed`, `0 graph nodes lost`) recorded in `ledger.md`.
