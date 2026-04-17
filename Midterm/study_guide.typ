#set page(margin: 0.5in)
#set text(size: 9pt)
#set heading(numbering: "1.1")
#set par(leading: 0.5em, spacing: 0.6em)
#show heading: set block(above: 0.8em, below: 0.4em)
#show heading.where(level: 1): set text(size: 14pt)
#show heading.where(level: 2): set text(size: 11pt)
#show heading.where(level: 3): set text(size: 9.5pt)

= CSCI 580 Midterm Study Guide

== Search algorithms

=== BFS, DFS, Dijkstra's, A\*

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  inset: 4pt,
  align: (left, left, center, center, center),
  stroke: none,
  table.hline(stroke: 1.5pt),
  table.header[*Algorithm*][*Data Structure*][*Optimal?*][*Complete?*][*Heuristic?*],
  table.hline(stroke: 0.75pt),
  [BFS], [Queue], [Yes (unweighted)], [Yes], [No],
  [DFS], [Stack], [No], [No (can loop)], [No],
  [Dijkstra's], [Priority Queue (by g)], [Yes], [Yes], [No],
  [A\*], [Priority Queue (by f=g+h)], [Yes (if h admissible)], [Yes], [Yes],
  table.hline(stroke: 1.5pt),
)

Tabular A\* columns: Node, g(n), h(n), f(n)=g+h, Parent. Always expand the lowest f. Watch for cheaper paths to nodes you've already seen.

Dijkstra's is literally A\* with h(n)=0. If an exam question asks what separates them, the answer is the heuristic.

=== Heuristic admissibility and consistency

*Admissibility:* $h(n) <= h^*(n)$ for all $n$ --- the heuristic never overestimates.

*Consistency:* $h(n) <= c(n, n') + h(n')$ for all edges (triangle inequality).

To prove admissibility: show $h(n) <= h^*(n)$ for all nodes. Geometric arguments or construction are the usual approach. If you need to prove both, do consistency first --- admissibility falls out of it for free.

Which heuristic fits which grid: 4-dir → Manhattan | 8-dir (uniform cost) → Chebyshev | 8-dir (diag=$sqrt(2)$) → Euclidean. \
Euclidean on a 4-dir grid is still admissible, but Manhattan is tighter, so A\* expands fewer nodes.

=== IDA\* (Iterative Deepening A\*)

Combines DFS space efficiency with A\* optimality. Each iteration runs DFS with a cost threshold (not a depth limit). Threshold starts at $f("start")$ and bumps up to the smallest $f$ that exceeded the last threshold. Yes, it re-explores nodes every iteration. That's the tradeoff --- time for memory.

== Game playing --- expect a tree problem here

=== Minimax

Maximizer picks max of children, minimizer picks min. Layers alternate, evaluated bottom-up from leaves. When working a tree: label every internal node MAX or MIN, then fill in values from the bottom.

=== Alpha-beta pruning

The three rules:
+ $alpha$ and $beta$ copy down from parent
+ Updates only happen on backtracking: MAX updates $alpha$, MIN updates $beta$
+ Prune when $alpha >= beta$

The easy mistake is thinking $alpha$/$beta$ pass across siblings. They don't --- they come from the parent. Pruning happens after you update, not before. And remember which player owns which variable.

Think of it this way: MAX raises the floor ($alpha$), MIN lowers the ceiling ($beta$). When the floor meets the ceiling, stop looking.

For practice, track Node, Type, $alpha$, $beta$, Value, and Pruned? in a table row by row.

== D\* and R\*

=== D\* (Dynamic A\*)
A\* for environments that change. The trick is incremental replanning with a backward heuristic (goal → node), so when an obstacle appears, costs propagate backward without recalculating the whole path. Comes up in robotics and navigation contexts.

=== R\* / RRT\*
For continuous, high-dimensional spaces like robot arm motion planning. RRT grows a tree by random sampling toward the nearest node. RRT\* improves on this: (1) pick the parent that actually gives the shortest path from start, (2) rewire nearby nodes through the new one if that's shorter. Probabilistically complete, unlike grid methods.

== Optimization

=== Simulated annealing
Accept worse solutions with a probability that shrinks as temperature cools. High temp = exploration, low temp = exploitation. Same idea as softmax temperature (see below).

=== Genetic algorithm
Population → Selection → Crossover → Mutation → repeat. Fitness function decides who survives.

== Softmax search

$P(a_i) = exp(f(a_i) / tau) / sum_j exp(f(a_j) / tau)$

High $tau$: probabilities flatten, more exploration. Low $tau$: concentrates on the best move, more exploitation. At $tau -> 0$ it's greedy; at $tau -> infinity$ it's uniform random.

Easy to mix up the direction. Just think of actual heat --- hot molecules bounce everywhere (exploration), cold ones sit still (exploitation).

== Knowledge representation and reasoning

=== Forward vs backward chaining

#table(
  columns: (1fr, 1fr, 1fr),
  inset: 4pt,
  align: (left, left, left),
  stroke: none,
  table.hline(stroke: 1.5pt),
  table.header[][*Forward*][*Backward*],
  table.hline(stroke: 0.75pt),
  [Direction], [Facts → Goals], [Goals → Facts],
  [Strategy], [Data-driven], [Goal-driven],
  [Search type], [BFS], [DFS],
  [Good at], [Deriving all conclusions], [Answering specific queries],
  [Watch out for], [Irrelevant derivations], [Cyclic dependencies],
  table.hline(stroke: 1.5pt),
)

When to use which: forward when you have new data and want everything that follows from it. Backward when you have a specific hypothesis and want to know if the facts support it.

=== Rete algorithm
Pattern matching for rule engines. The idea is to build a network that processes facts incrementally instead of re-evaluating every rule from scratch. Facts go in, matching rules fire, new facts come out, and those get pushed through again until nothing new fires. In the airline example from the slides, Joe's initial facts produce Gold status on the first pass, and that new fact triggers the +100% bonus miles rule on the second pass.

=== Taxonomy vs ontology
Taxonomy is hierarchical classification in one domain (a tree). Ontology captures relationships across domains (a graph). Ontology connects taxonomies.

=== RDF → RDFS → OWL
RDF: subject-predicate-object triples. RDFS: adds class hierarchies and property domains/ranges. OWL: full ontology language with logical constraints and cardinality.

== Learning-based AI

=== Decision trees
Each internal node tests a feature, branches are outcomes, leaves are class labels.

=== Neural networks
Single perceptron: weighted sum → activation → output. Gradient descent adjusts weights to minimize loss. Backprop applies the chain rule to push gradients through layers. Multilayer perceptrons handle non-linearly separable problems (the classic example is XOR). For multiclass: one output node per class, softmax over the output layer.

== The three paradigms (quick reference)

#table(
  columns: (1fr, 1fr, 1fr),
  inset: 4pt,
  align: (left, left, left),
  stroke: none,
  table.hline(stroke: 1.5pt),
  table.header[*Paradigm*][*Knowledge as...*][*How it works*],
  table.hline(stroke: 0.75pt),
  [Problem solving], [Numbers / heuristics], [Drive search strategy],
  [Expert systems], [Logic / rules], [Flow facts through rule network],
  [KR&R], [Taxonomy / ontology], [Semantic linking + querying],
  table.hline(stroke: 1.5pt),
)

== Exam strategy

On tree problems (minimax, alpha-beta, A\*): go slow, label everything, draw the tree if they don't give you one. Track state in a table --- it's easy to lose your place otherwise.

A\* tabular: double-check $f(n)$ arithmetic. Don't re-expand closed nodes unless you find a cheaper path.

Heuristic proofs: write the admissibility definition, then show $h(n) <= h^*(n)$ for each case.

Short answer: definition first, distinguishing feature second. A sentence beats a paragraph.
