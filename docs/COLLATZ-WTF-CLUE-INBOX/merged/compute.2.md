
## CORRECTION: cycle odd-fraction (previous entry overstated)
- What: plot data/plots shows the q=3 primitive-cycle odd fractions are NOT a tight band at ln2/ln3: short cycles scatter 0.15–1.0, and the longest ones (length 60–141) sit between 0.49 and 0.63, mostly just under ln2/ln3=0.631. Ignore the 'hugs ln2/ln3' wording; keep only: d=±139 has 36 primitive cycles, d=±23: 11, d=±193: 10, d=±13: 9 (d=1: 4).
- Evidence: COMPUTED (data/cycles_q3.csv, plots/08).

## Inverse-tree: exact 1/3-1/3-1/3 mod-3 split, growth rate 1.263763
- What: nodes at depth d (A005186) grow like lambda^d with lambda = 1.2637637 (a(d)/a(d-1) converges to 7 digits by d≈80; a(106)=39,104,443,801). At every depth the nodes are split among residues 0/1/2 mod 3 with fractions 0.333333/0.333333/0.333333 (deviation < 3e-7 at depth 105). The fraction of nodes with two children tends to lambda-1=0.2638 (not the naive 1/3). 
- Evidence: COMPUTED exhaustively to depth 106 (src/invtree.c, A005186 first 30 terms match OEIS).
- Why a clue: the sub-1/3 branching (0.2638 vs naive 0.333) is exactly what keeps the tree thin enough to be consistent with every n eventually landing in it; lambda<4/3 means predecessor count per depth is sub-exponential in the 'random-model' sense. A proof that the tree covers ALL integers is equivalent to Collatz; density of covered integers by depth is computable.
