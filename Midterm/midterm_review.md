# Midterm Review

CSCI 580 Artificial Intelligence, Week 8

## Topics for the first half

### AI, Classical

- History of AI
- Search-Based Problem Solving
  - Pathfinding
    - BFS/DFS -> Dijkstra's
    - A\* -> D\* -> R\*
    - Heuristic -> Random -> Probability Driven
  - Game Playing
    - Minimax -> Alpha-Beta Pruning
    - IDA\* -> MCTS -> Softmax Search
    - Heuristic -> Random -> Probability Driven
- AI for Optimization
  - Simulated Annealing
  - Genetic Algorithm
- Knowledge Representation and Reasoning
  - Forward/Backward Chaining
  - Rete Network -> Expert Systems
  - RDF -> RDFS -> OWL
  - Rule-Based AI
  - Constraint Satisfaction AI

### AI, Learning-Based

- Decision Tree
- Neural Network
  - Perceptron
  - Gradient Descent
  - Back Propagation
  - Multilayer Perceptron
  - Multiclass Classification

## Brief History of AI

### Early Boom (1956 -- 1980)

- Symbolic Problem Solving
- Search-based
- Optimization-based

### Resurgence (1980s -- 1990)

- Knowledge Representation and Reasoning
- **Expert Systems**: AI experienced a revival which used rules and knowledge bases for specialized tasks.

### Moden (1990s -- current)

- Learning-based

## Pathfinding Algorithms

### Breadth-First Search (BFS):

- **Type:** Uninformed search
- **Mechanism:** Explores all nodes at the present depth level before moving on to the next level.
- **Use Case:** Ideal for finding the shortest path in unweighted grids or graphs.

### Depth-First Search (DFS):

- **Type:** Uninformed search
- **Mechanism:** Explores as far as possible along each branch before backtracking.
- **Use Case:** Suitable for exploring all possible paths, but not optimal for shortest paths.

### Dijkstra's Algorithm (Best-First):

- **Type:** Informed search
- **Mechanism:** Uses a priority queue to explore the cheapest path first.
- **Use Case:** Finds the shortest path in weighted graphs without negative edges.

### A\* (A-star) (Best-First):

- **Type:** Heuristic search
- **Mechanism:** Combines Dijkstra's with a heuristic to prioritize nodes closer to the goal.
- **Use Case:** Efficiently finds the shortest path in weighted graphs, balancing cost and heuristic.

## Distance Based Heuristic

Given points p1(x1, y1) and p2(x2, y2):

### Euclidean

`d_E(p1, p2) = sqrt((x2 - x1)^2 + (y2 - y1)^2)`

Appropriate for grids where diagonal movement is allowed. It provides an estimate based on the straight-line distance between points.

### Manhattan

`d_M(p1, p2) = |x2 - x1| + |y2 - y1|`

Suitable for grids where only horizontal and vertical movements are allowed.

### Chebyshev

`d_C(p1, p2) = max(|x2 - x1|, |y2 - y1|)`

Suitable for a robot that can move in any of the 8 directions. When moving diagonally in a grid, it effectively moves one unit in both horizontal and vertical directions. Hence, the number of moves needed to reach the target is determined by the greater of the horizontal or vertical distance because a single diagonal move decreases both dimensions by 1.

## Heuristic Search (Informed)

### Heuristic Search Algorithms

- **Purpose**: Used to find optimal paths or solutions efficiently in various problems such as pathfinding and puzzle-solving.
- **Example**: A\* (A-star) algorithm is a popular heuristic search algorithm for finding the shortest path in graphs.

### Key Concepts

- **Admissibility**: Ensures that a heuristic never overestimates the cost to reach the goal.
- **Consistency**: Ensures that the heuristic satisfies the triangle inequality, maintaining a certain level of optimality.

## D\* Algorithm

*D (Dynamic A\*) Algorithm*

- **Purpose**: Efficiently find paths in environments that change over time.
- **Use Case**: Robotics and navigation systems where obstacles or environments are dynamic.

**Key Features**

- **Incremental Updates**: Updates the pathfinding solution efficiently when the environment changes.
- **Two Variants**:
  - *D Lite\**: Simplified version of D\* that focuses on efficient replanning.

**Algorithm Steps**

1. **Initialization**: Set up the initial path using a heuristic similar to A\*.
2. **Pathfinding**: Search for the shortest path to the goal.
3. **Replanning**: Adjust the path as new obstacles are detected or the environment changes.
4. **Update Costs**: Recalculate costs and update the path dynamically.

## Backward Heuristic

### Definition

- **Backward Heuristic**: This heuristic involves estimating the cost from the goal to a node rather than from a node to the goal. It is used to help efficiently update the cost and path when the environment changes.

### Purpose

- **Path Update Efficiency**: When changes occur in the environment (such as obstacles appearing or disappearing), the backward heuristic allows the algorithm to efficiently update the path by propagating changes from the goal backwards through the path rather than recalculating the entire path from scratch.

## R\* Algorithm

*R\* (Rapidly-exploring Random Tree Star) Algorithm*

- **Purpose**: Efficiently explore and find optimal paths in high-dimensional spaces.
- **Use Case**: Motion planning in robotics and autonomous systems.

**Key Features**

- **Rapid Exploration**: Builds a tree by rapidly exploring the space.
- **Optimization**: Continuously refines the path to find an optimal solution.

**Algorithm Steps**

1. **Initialization**: Start with an initial tree from the start point.
2. **Random Sampling**: Generate random samples in the space.
3. **Tree Expansion**: Expand the tree towards the randomly sampled points.
4. **Path Optimization**: Refine paths to improve the quality and efficiency.

### RRT vs RRT\* Algorithm Illustration

- **RRT**: Red path to the new node N from the nearest node. N is a unit distance away from the nearest node along the random direction.
- **RRT\* Step 1**: Red path to N because it's the shortest from start via A, B or C. Select the shortest path via existing nodes in a predefined area centered on N.
- **RRT\* Step 2**: Adjust path to A because it's shorter from start via N. Adjust paths of existing node(s).

## Game Playing -- Minimax

Tree structure (top to bottom):

- **Maximizer** (root): picks max of children
- **Minimizer**: picks min of children
- **Maximizer**: picks max of children
- **Endpoint** (leaves): terminal values

Example: Leaves = [-1, 3, 5, 1, -6, -4, 0, 9]. Maximizer level picks max(-1,3)=3, max(5,1)=5, max(-6,-4)=-4, max(0,9)=9. Minimizer picks min(3,5)=3, min(-4,9)=-4. Root maximizer picks max(3,-4)=3.

## Alpha-Beta Pruning -- Homework A3 Answer

alpha, beta are:

- Copied from parent when traversing down.
- Updated only during back tracking
  - Maximizer only updates alpha
  - Minimizer only updates beta

Pruning occurs when alpha >= beta. In the example tree (leaves: 5, 6, 1, 5, 3, 9, 2, 6):

- After evaluating the left subtree, alpha=5 at root Min level, beta updates to 5->3
- A branch with value >=1 is pruned (alpha >= beta)
- Right subtree: alpha=3, beta updates to 5->2, a branch with value <=2 is pruned

## BFS, DFS, and IDA\* Traversal Orders

### BFS

Level-order traversal: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32

### DFS

Depth-first traversal: 1, 2, 3, 6, 10, 13, 14, ...

### IDA\* (Iterative Deepening A\*)

**Iterative Deepening**: IDA\* performs a series of depth-first searches, each with a progressively increasing cost limit. It essentially combines the depth-first search's space efficiency with the breadth-first search's ability to find the optimal path.

- **1st iteration**: Explores depth 0 (nodes 1, 2, 3)
- **2nd iteration**: Explores to depth 1 (nodes 1-9)
- **3rd iteration**: Explores to depth 2 (nodes 1-18)
- **4th iteration?**: Full tree exploration

## Softmax Search Key Concept

### Exploration vs. Exploitation

- **Exploration**: Trying different moves to gain more knowledge.
- **Exploitation**: Choosing the best move based on known information.
- **Softmax Search**: Balances between these two by introducing randomness in move selection.

### Softmax Function

`P(a_i) = exp(f(a_i) / tau) / sum_j(exp(f(a_j) / tau))`

- `f(a_i)`: Evaluation score of action a_i.
- `tau`: **Temperature** parameter controlling randomness.

### Dynamic Temperature Adjustment

- **Early game**: Use higher temperature to explore more. (Higher temperature flattens probabilities across "so-so" and "best" moves)
- **Late game**: Lower temperature to focus on exploitation of the best moves. (Lower temperature concentrates probability on "better" to "best" moves)

## Forward/Backward Chaining

Forward Chaining: Facts -> (AND/OR rules) -> Decisions (left to right)

Backward Chaining: Decisions -> (AND/OR rules) -> Facts (right to left)

### Forward Chaining

Forward chaining is a **data-driven** approach, meaning it starts with known facts and uses rules to infer new facts until no more inferences can be made, or a specific goal is reached.

**Key Features:**

- **Breadth-First Search**: Forward chaining is typically implemented as a breadth-first search, as it systematically applies all applicable rules to infer new facts.
- **Complete**: It tries all possible rules and derives all possible conclusions given the facts.

### Backward Chaining

Backward chaining is a **goal-driven** approach. It starts with a goal (or query) and works backward, trying to prove the goal by finding facts that support it. If a goal cannot be immediately proven, it looks for rules that can establish the goal and works backward until it reaches known facts or fails to find a solution.

**Key Features:**

- **Depth-First Search**: Backward chaining is typically implemented as a depth-first search because it focuses on a specific goal and its sub-goals, going deeper into the reasoning tree.
- **Efficiency**: It is goal-driven, so it only explores rules that are relevant to proving the current goal, making it efficient for goal-oriented problems.
- **Potential for Loops**: Care must be taken to avoid infinite loops if a goal is cyclically dependent on itself.

## Rete Algorithm

Ensuring efficient pattern matching even when dealing with a large set of rules and facts.

- Decouple rule evaluation from execution sequencing
- By Dr Charles L. Forgy of Carnegie Mellon University.
- Rete is a Latin word which means "net".
- It is a very efficient algorithm for matching facts against the patterns in rules.

Reference: https://en.wikipedia.org/wiki/Rete_algorithm

### Rules -> Rete Network

Rules responsible for processing an Airline member's activity:

1. IF **reward miles** for last year OR current year > 25k and <= 100k, THEN **status** = Silver.
2. IF reward miles for last year OR current year > 100k, THEN **status** = Gold.
3. IF **flight** miles < 500, THEN reward 500 miles.
4. IF **flight** miles >= 500, THEN reward flight miles.
5. IF **category** is business OR first (class), THEN reward 50% bonus miles.
6. IF **status** is Silver AND airline is not partner, THEN reward 20% bonus miles.
7. IF **status** is Gold AND airline is not partner, THEN reward 100% bonus miles.
8. IF member signed up for **3-flights-for-5k-in-March** AND **number of return flights in March** 2011 >= 3, THEN reward 5k additional miles.
9. IF **status** becomes Gold, THEN reward 8 upgrade certificates.

### Evaluate -- Push Data/Fact Through the Network

Facts about "Joe" (>100k miles, 3-for-5k promo, March flights >=3) and flight "IAD-SFO" (>=500 mi, first category, not partner) are pushed through the Rete network, activating rules 6 and 7, producing outcomes: Gold status, +flight mi, +500 mi, +50% mi, +5k mi, etc.

### Rete Cycle: Re-Evaluate & Re-Execute

After initial evaluation produces new facts (e.g., Gold status), push updated data/facts top down again. This triggers additional rules -- e.g., rule 7 now fires (+100% mi) because Joe now has Gold status and airline is not partner.

## Taxonomy

A taxonomy is a group of related things. Taxonomies define categories within a single domain. In this case, the product domain. A taxonomy can't connect to other domains on its own. That's a job for an ontology.

## Ontology

An ontology captures multidimensional relationships. It connects taxonomies to provide rich information about the business environment.

The interrelationships among the entities in the taxonomy are the essence of the ontology. Therefore, the ontology reflects a broad view of the business and a detailed description of its components.

## Problem Solving Algorithms vs Expert System vs Knowledge Representation & Reasoning

### Problem Solving Algorithms

- Knowledge/Heuristic -> numbers
- Use numbers to drive the problem solving strategy

### Expert System Solutions

- Knowledge -> Logic
- Logic -> Data Structure
- Run data through logic -> Flow facts through data structure, to make decisions

### Knowledge Representation & Reasoning

- Knowledge/Relationships -> Taxonomy & Ontology
- Web Data -> Semantically Linked Data
- Querying -> Reasoning
