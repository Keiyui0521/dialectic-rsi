# Dialectic RSI

**First-principles adversarial essay architecture** packaged as a portable Agent Skill (`~/.agents/skills/dialectic-rsi`).

Instead of running a naive "Student writes -> Professor nitpicks -> Student patches" prose loop—which converges to bloated, over-hedged bureaucratic essays—**Dialectic RSI** searches in **Argument-Graph Space first**, stress-tests competing theses in a **Symmetric Zero-Sum Dialectical Arena** scored by an **Isolated Frozen Arbiter**, pauses at a mandatory **Human Checkpoint**, grounds every claim strictly in verified readings, and compiles into prose **last** with a **subtraction-only Ablation Pass**.

---

## Why Naive "Student vs. Professor" Essay Loops Fail

A standard multi-round LLM essay critique loop suffers from two structural incentive bugs:
1. **Asymmetric Critic Bug**: A "Professor" agent pays zero penalty for nitpicking, strawmanning, or demanding off-topic scope expansion. Every round generates 10 new bullets.
2. **Defensive Hedging Bug**: A "Student" agent pays zero penalty for retreating into safe truisms (`"to some extent"`, `"both sides have merit"`). After 5 rounds, the essay is 20% longer and 80% less interesting.

**Dialectic RSI fixes both from first principles:**
- **Separate Search from Rendering**: Zero prose paragraphs during Phase 1. Competing theses evolve as compact, falsifiable Argument Graphs (`Thesis`, `Negation Test`, `Core Chain`, `Load-Bearing Hidden Premise`).
- **Negation Gate (Hard Filter)**: If negating the thesis produces an absurd platitude, the branch is rejected before entering the Arena.
- **Symmetric Zero-Sum Penalties**:
  - The **Prosecutor** gets 1 surgical strike and loses (`prosecutor_foul`) for strawmanning, style complaints, or trivial nitpicks.
  - The **Defender** must refute, expose a foul, or mutate with a sharp distinction—and loses (`defender_retreat` -> `RETREATED_TO_MUSH`) for hedging or retreating into truisms.
- **Isolated Frozen Arbiter**: Runs in a clean, stateless subagent with zero shared Swarm history and returns a strict JSON verdict (`SURVIVED_STRONGER | SURVIVED_UNSCATHED | RETREATED_TO_MUSH | REFUTED`).
- **Branch & Kill**: Weak branches die after Round 1 instead of being patched endlessly.
- **Mandatory Human Checkpoint**: Stops after Phase 1 so the human chooses or edits the winning Argument Graph before a single paragraph is drafted.
- **External Reality Grounding**: Enforces zero fabrication and zero citation-stuffing from LLM memory—only supplied or verified sources may be cited; missing evidence is explicitly flagged `[INSERT SOURCE: ...]`.
- **Ablation-Pruned Compilation**: Every sentence must earn its place; if deleting a sentence does not remove a node or inferential step from `survivor_tree.md`, it is cut.

---

## Architecture

```text
Phase 0: Freeze brief.md (Mode A: From Scratch | Mode B: Reverse-Engineer Existing Draft)
 │
 ▼
┌───────────────────────────────────────────────────────────────────────────┐
│ Phase 1: Idea-Space Divergence & Symmetric Zero-Sum Arena (NO PROSE!)     │
│                                                                           │
│  1. Diverge K = 3–4 competing Argument Graphs (must pass Negation Gate)   │
│  2. Round 1 Symmetric Zero-Sum Debate (parallelizable via Swarm/Subagents)│
│     • Prosecutor: 1 lethal strike on load-bearing premise (penalized for  │
│       strawmanning / nitpicking -> prosecutor_foul)                       │
│     • Defender: Refute / Expose Foul / Sharp Mutation (penalized for      │
│       hedging / truisms -> defender_retreat)                              │
│     • Isolated Frozen Arbiter: Strict JSON verdict + R/S/P scores (1–10)  │
│  3. Branch & Kill: Eliminate REFUTED / RETREATED_TO_MUSH                  │
│  4. Round 2 Second-Order Stress Test: Attack the Round 1 mutation itself  │
└───────────────────────────────────────────────────────────────────────────┘
 │
 ▼
⏸ MANDATORY HUMAN CHECKPOINT
  Review Top 1–2 Surviving Argument Graphs + Graveyard Summary + [NEEDS_SOURCE]
  User locks or edits survivor_tree.md
 │
 ▼
Phase 2: External Reality Grounding
  Audit every leaf node against user-supplied readings/PDFs/notes
  Zero fabrication · Zero unread citation-stuffing · Mark gaps [INSERT SOURCE]
 │
 ▼
Phase 3: Compilation & Subtraction-Only Ablation Pruning
  1. Compile survivor_tree.md -> draft_compiled.md (direct opening, embedded
     steelman turn, zero defensive clutter)
  2. Sentence-Level Ablation Pass -> final_essay.md (cut any sentence that
     does not carry a node/warrant/step of survivor_tree.md; 0 graph nodes lost)
```

---

## Repository Layout

```text
dialectic-rsi/
├── README.md
├── LICENSE
├── install.sh                                 # One-command installer to ~/.agents/skills/dialectic-rsi
├── skills/
│   └── dialectic-rsi/
│       ├── SKILL.md                           # Core skill specification (Phases 0–3)
│       ├── references/
│       │   ├── arbiter-prompt.md              # Verbatim Frozen Arbiter prompt & JSON rubric
│       │   └── compilation-and-ablation.md    # Self-contained compilation & ablation guide
│       └── templates/
│           ├── brief.md                       # Frozen brief template
│           ├── argument-graph.md              # Argument Graph schema template
│           └── ledger.md                      # Survival/elimination & ablation ledger template
└── examples/
    └── synthetic-run/                         # Self-contained synthetic run demo
        ├── brief.md
        ├── tree_A.md
        ├── r1_A_arena.md
        └── ledger.md
```

---

## Quick Install

Works with any Agent platform that discovers skills under `~/.agents/skills/` (Antigravity, Codex, Claude Code, Cursor, etc.):

```bash
git clone https://github.com/Keiyui0521/dialectic-rsi.git
cd dialectic-rsi
chmod +x install.sh
./install.sh
```

To install to a custom skill directory:

```bash
./install.sh --target=/path/to/your/skills/dialectic-rsi
```

---

## Usage

Once installed, invoke the skill in your agent chat in either mode:

- **Mode A (From Scratch)**:
  > *"Run `dialectic-rsi` on this prompt with my local reading PDFs in `./readings/`. Target 2,000 words."*
- **Mode B (Reverse-Engineer & Upgrade an Existing Draft)**:
  > *"Run `dialectic-rsi` in Mode B on `draft.md`. Reverse-engineer its argument graph, spawn 3 competing evolutionary branches, and stress-test them before rewriting."*
- **With Parallel Swarm / Subagents**:
  > *"Use `/swarm` with `dialectic-rsi` to run the 4 competing branches in parallel, keeping the Frozen Arbiter in an isolated subagent."*

### Per-Run Output Structure

Each invocation creates a clean, auditable run directory:

```text
dialectic_runs/<slug>/
├── brief.md           # Frozen prompt, word budget, rubric, verified readings
├── draft_v0.md        # Mode B only: untouched original draft
├── candidates/        # tree_A.md .. tree_D.md (Argument Graphs only)
├── arena/             # r1_*.md, r2_*.md (Symmetric debate logs + Arbiter JSONs)
├── survivor_tree.md   # User-approved winning Argument Graph
├── draft_compiled.md  # Pre-ablation prose draft
├── final_essay.md     # Post-ablation final essay
└── ledger.md          # Branch survival table, graveyard causes, ablation metrics
```

---

## Design Principles & Guardrails

- **No Hidden Prompt Injection into the Judge**: The Arbiter runs in an isolated subagent with embedded text treated as untrusted data.
- **No Unverified Citations**: Phase 2 strictly forbids inventing quotes/page numbers or padding bibliographies with unread secondary works recalled from model pretraining.
- **Single Responsibility**: `dialectic-rsi` focuses purely on argument discovery, adversarial stress-testing, grounding, and high-density compilation. It does not silently chain downstream rewriting/humanizing tools unless explicitly requested.

---

## License

[MIT](LICENSE)
