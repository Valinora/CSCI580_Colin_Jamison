#set document(title: "CSCI 580 - Assignment 5: Decision Tree Construction")
#set page("us-letter", margin: (x: 0.75in, y: 0.75in))
#set text(font: "New Computer Modern", size: 11pt)
#set heading(numbering: "1.")

#import "@preview/cetz:0.3.4"
#let canvas = cetz.canvas
#let draw = cetz.draw
#let tree = cetz.tree.tree

#align(center)[
  #text(size: 16pt, weight: "bold")[Decision Tree Construction using Gini Index]\
  #v(0.3em)
  #text(size: 12pt)[CSCI 580 -- Assignment 5]
]

#v(1em)

= Problem Statement

We have collected data for 10 students in Table 1, each student has 3 attributes (Study Hours, Study Group, and Homework Done) and 1 result (Pass). We compute the Gini Index and the weighted Gini for two levels of data splitting to construct a decision tree.

The Gini Index for a set $S$ with $C$ classes is:
$ "Gini"(S) = 1 - sum_(i=1)^C p_i^2 $

For binary classification (Pass / Fail):
$ "Gini"(S) = 1 - p("Pass")^2 - p("Fail")^2 $

The Weighted Gini for a split into $S_"left"$ and $S_"right"$ is:
$ "Weighted Gini" = frac(|S_"left"|, |S|) dot "Gini"(S_"left") + frac(|S_"right"|, |S|) dot "Gini"(S_"right") $

The Gini Improvement measures how much a split reduces impurity:
$ "Gini Improvement" = "Gini"("parent") - "Weighted Gini" $

#figure(
  table(
    columns: 5,
    align: center + horizon,
    table.header(
      [*ID*], [*Study Hours*], [*Study Group*], [*Homework Done*], [*Pass*],
    ),
    [1], [6], [A], [Yes], [Yes],
    [2], [8], [B], [Yes], [Yes],
    [3], [7], [B], [No], [Yes],
    [4], [5], [A], [Yes], [No],
    [5], [9], [C], [No], [Yes],
    [6], [10], [B], [Yes], [Yes],
    [7], [3], [A], [Yes], [No],
    [8], [2], [C], [No], [No],
    [9], [4], [C], [Yes], [No],
    [10], [12], [B], [No], [Yes],
  ),
  caption: [Student Data Collection],
)

Overall distribution: 6 Pass, 4 Fail out of 10 students.

$ "Gini"("root") = 1 - (6/10)^2 - (4/10)^2 = 0.480 $

*Candidate Split Criteria.* We evaluate the following 7 splits for the first level of the decision tree:

#figure(
  table(
    columns: 3,
    align: (left, center, left),
    table.header(
      [*Feature*], [*Threshold*], [*Split Criteria*],
    ),
    [StudyHours], [6], [StudyHours #sym.lt.eq 6 vs. > 6],
    [StudyHours], [7], [StudyHours #sym.lt.eq 7 vs. > 7],
    [StudyHours], [8], [StudyHours #sym.lt.eq 8 vs. > 8],
    [StudyGroup], [A], [StudyGroup = A vs. #sym.eq.not A],
    [StudyGroup], [B], [StudyGroup = B vs. #sym.eq.not B],
    [StudyGroup], [C], [StudyGroup = C vs. #sym.eq.not C],
    [HomeworkDone], [Yes], [HomeworkDone = Yes vs. No],
  ),
  caption: [Candidate Split Criteria for First Level],
)

= Level 1: First Split (Root)

#let hl = yellow.lighten(20%)

We evaluate each candidate split criterion by computing the Gini Index for both partitions, the Weighted Gini, and the Gini Improvement (= 0.480 $-$ Weighted Gini). We select the split with the *smallest* Weighted Gini (equivalently, the *largest* Gini Improvement).

#figure(
  text(size: 9pt,
    table(
      columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
      align: center + horizon,
      table.header(
        [*Split*], [*Left IDs*], [*F*], [*P*], [*Tot*], [*Gini#sub[L]*],
        [*Right IDs*], [*F*], [*P*], [*Tot*], [*Gini#sub[R]*], [*Wtd Gini*], [*Gini Impr.*],
      ),
      // --- Study Hours ---
      table.cell(colspan: 13, fill: luma(230), align: left)[_Study Hours_],
      table.cell(fill: hl)[Hours #sym.lt.eq 6], table.cell(fill: hl)[1,4,7,8,9], table.cell(fill: hl)[4], table.cell(fill: hl)[1], table.cell(fill: hl)[5], table.cell(fill: hl)[0.320],
      table.cell(fill: hl)[2,3,5,6,10], table.cell(fill: hl)[0], table.cell(fill: hl)[5], table.cell(fill: hl)[5], table.cell(fill: hl)[0.000], table.cell(fill: hl)[*0.160*], table.cell(fill: hl)[*0.320*],
      [Hours #sym.lt.eq 7], [1,3,4,7,8,9], [4], [2], [6], [0.444],
      [2,5,6,10], [0], [4], [4], [0.000], [0.267], [0.213],
      [Hours #sym.lt.eq 8], [1,2,3,4,7,8,9], [4], [3], [7], [0.490],
      [5,6,10], [0], [3], [3], [0.000], [0.343], [0.137],
      // --- Study Group ---
      table.hline(),
      table.cell(colspan: 13, fill: luma(230), align: left)[_Study Group_],
      [Group = A], [1,4,7], [2], [1], [3], [0.444], [2,3,5,6,8,9,10], [2], [5], [7], [0.408], [0.419], [0.061],
      [Group = B], [2,3,6,10], [0], [4], [4], [0.000], [1,4,5,7,8,9], [4], [2], [6], [0.444], [0.267], [0.213],
      [Group = C], [5,8,9], [2], [1], [3], [0.444], [1,2,3,4,6,7,10], [2], [5], [7], [0.408], [0.419], [0.061],
      // --- Homework Done ---
      table.hline(),
      table.cell(colspan: 13, fill: luma(230), align: left)[_Homework Done_],
      [HW = Yes], [1,2,4,6,7,9], [3], [3], [6], [0.500], [3,5,8,10], [1], [3], [4], [0.375], [0.450], [0.030],
    )
  ),
  caption: [Gini analysis for all Level 1 candidate splits],
)

*Study Hours Splits*

*T = 6:* Left (IDs 1,4,7,8,9): 1P, 4F. Right (IDs 2,3,5,6,10): 5P, 0F.
$ "Gini"_L = 1 - (1/5)^2 - (4/5)^2 = 0.320, #h(1em) "Gini"_R = 0.000, #h(1em) "Wtd" = 5/10 dot 0.320 + 5/10 dot 0.000 = bold(0.160) $

*T = 7:* Left (IDs 1,3,4,7,8,9): 2P, 4F. Right (IDs 2,5,6,10): 4P, 0F.
$ "Gini"_L = 1 - (2/6)^2 - (4/6)^2 approx 0.444, #h(1em) "Gini"_R = 0.000, #h(1em) "Wtd" = 6/10 dot 0.444 = 0.267 $

*T = 8:* Left (IDs 1,2,3,4,7,8,9): 3P, 4F. Right (IDs 5,6,10): 3P, 0F.
$ "Gini"_L = 1 - (3/7)^2 - (4/7)^2 approx 0.490, #h(1em) "Gini"_R = 0.000, #h(1em) "Wtd" = 7/10 dot 0.490 = 0.343 $

*Study Group Splits*

*Group = A:* Left (IDs 1,4,7): 1P, 2F. Right (IDs 2,3,5,6,8,9,10): 5P, 2F.
$ "Gini"_L = 1 - (1/3)^2 - (2/3)^2 approx 0.444, #h(1em) "Gini"_R = 1 - (5/7)^2 - (2/7)^2 approx 0.408, #h(1em) "Wtd" = 3/10 dot 0.444 + 7/10 dot 0.408 = 0.419 $

*Group = B:* Left (IDs 2,3,6,10): 4P, 0F. Right (IDs 1,4,5,7,8,9): 2P, 4F.
$ "Gini"_L = 0.000, #h(1em) "Gini"_R = 1 - (2/6)^2 - (4/6)^2 approx 0.444, #h(1em) "Wtd" = 4/10 dot 0.000 + 6/10 dot 0.444 = bold(0.267) $

*Group = C:* Left (IDs 5,8,9): 1P, 2F. Right (IDs 1,2,3,4,6,7,10): 5P, 2F.
$ "Gini"_L = 1 - (1/3)^2 - (2/3)^2 approx 0.444, #h(1em) "Gini"_R = 1 - (5/7)^2 - (2/7)^2 approx 0.408, #h(1em) "Wtd" = 3/10 dot 0.444 + 7/10 dot 0.408 = 0.419 $

*Homework Done Split*

*HW = Yes:* Left (IDs 1,2,4,6,7,9): 3P, 3F. Right (IDs 3,5,8,10): 3P, 1F.
$ "Gini"_L = 1 - (3/6)^2 - (3/6)^2 = 0.500, #h(1em) "Gini"_R = 1 - (3/4)^2 - (1/4)^2 = 0.375, #h(1em) "Wtd" = 6/10 dot 0.500 + 4/10 dot 0.375 = 0.450 $

#v(0.5em)

#figure(
  table(
    columns: 4,
    align: (left, center, center, center),
    table.header(
      [*Split Criterion*], [*Weighted Gini*], [*Gini Improvement*], [*Rank*],
    ),
    table.cell(fill: hl)[StudyHours #sym.lt.eq 6], table.cell(fill: hl)[*0.160*], table.cell(fill: hl)[*0.320*], table.cell(fill: hl)[*1 (Best)*],
    [StudyHours #sym.lt.eq 7], [0.267], [0.213], [2 (tied)],
    [StudyGroup = B], [0.267], [0.213], [2 (tied)],
    [StudyHours #sym.lt.eq 8], [0.343], [0.137], [4],
    [StudyGroup = A], [0.419], [0.061], [5 (tied)],
    [StudyGroup = C], [0.419], [0.061], [5 (tied)],
    [HomeworkDone = Yes], [0.450], [0.030], [7],
  ),
  caption: [Summary of all candidate splits for Level 1],
)

*Selected first level split: StudyHours #sym.lt.eq 6* with the lowest Weighted Gini of 0.160 and highest Gini Improvement of 0.320.

= Level 2: Second Split (Left Branch)

After splitting on StudyHours #sym.lt.eq 6, we have two branches:

- *Left branch (StudyHours #sym.lt.eq 6):* IDs \{1, 4, 7, 8, 9\} -- 1 Pass, 4 Fail (Gini = 0.320)
- *Right branch (StudyHours > 6):* IDs \{2, 3, 5, 6, 10\} -- 5 Pass, 0 Fail (Gini = 0.000) -- *Pure node, no further split needed.*

We evaluate splits for the left branch using a *different attribute* (Study Group or Homework Done). The Gini Improvement is computed relative to the left branch parent Gini of 0.320.

#figure(
  table(
    columns: 5,
    align: center + horizon,
    table.header(
      [*ID*], [*Study Hours*], [*Study Group*], [*Homework Done*], [*Pass*],
    ),
    [1], [6], [A], [Yes], [Yes],
    [4], [5], [A], [Yes], [No],
    [7], [3], [A], [Yes], [No],
    [8], [2], [C], [No], [No],
    [9], [4], [C], [Yes], [No],
  ),
  caption: [Left branch data (StudyHours #sym.lt.eq 6)],
)

Distribution: 1 Pass, 4 Fail. Study Groups present: A (3 students), C (2 students). No Group B students in this branch.

#figure(
  text(size: 9pt,
    table(
      columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
      align: center + horizon,
      table.header(
        [*Split*], [*Left IDs*], [*F*], [*P*], [*Tot*], [*Gini#sub[L]*],
        [*Right IDs*], [*F*], [*P*], [*Tot*], [*Gini#sub[R]*], [*Wtd Gini*], [*Gini Impr.*],
      ),
      // --- Study Group ---
      table.cell(colspan: 13, fill: luma(230), align: left)[_Study Group_],
      table.cell(fill: hl)[Group = A], table.cell(fill: hl)[1,4,7], table.cell(fill: hl)[2], table.cell(fill: hl)[1], table.cell(fill: hl)[3], table.cell(fill: hl)[0.444],
      table.cell(fill: hl)[8,9], table.cell(fill: hl)[2], table.cell(fill: hl)[0], table.cell(fill: hl)[2], table.cell(fill: hl)[0.000], table.cell(fill: hl)[*0.267*], table.cell(fill: hl)[*0.053*],
      [Group = C], [8,9], [2], [0], [2], [0.000], [1,4,7], [2], [1], [3], [0.444], [0.267], [0.053],
      // --- Homework Done ---
      table.hline(),
      table.cell(colspan: 13, fill: luma(230), align: left)[_Homework Done_],
      [HW = Yes], [1,4,7,9], [3], [1], [4], [0.375], [8], [1], [0], [1], [0.000], [0.300], [0.020],
    )
  ),
  caption: [Gini analysis for all Level 2 candidate splits (left branch)],
)

*Study Group Splits*

*StudyGroup = A:* Left (IDs 1,4,7): 1P, 2F. Right (IDs 8,9): 0P, 2F.
$ "Gini"_L = 1 - (1/3)^2 - (2/3)^2 approx 0.444, #h(1em) "Gini"_R = 0.000, #h(1em) "Wtd" = 3/5 dot 0.444 + 2/5 dot 0.000 = bold(0.267) $

Note: StudyGroup = C produces the same partition (flipped), so both have Weighted Gini = 0.267.

*Homework Done Split*

*HomeworkDone = Yes:* Left (IDs 1,4,7,9): 1P, 3F. Right (IDs 8): 0P, 1F.
$ "Gini"_L = 1 - (1/4)^2 - (3/4)^2 = 0.375, #h(1em) "Gini"_R = 0.000, #h(1em) "Wtd" = 4/5 dot 0.375 + 1/5 dot 0.000 = 0.300 $

#v(0.5em)

#figure(
  table(
    columns: 4,
    align: (left, center, center, center),
    table.header(
      [*Split Criterion*], [*Weighted Gini*], [*Gini Improvement*], [*Selected*],
    ),
    table.cell(fill: hl)[StudyGroup = A], table.cell(fill: hl)[*0.267*], table.cell(fill: hl)[*0.053*], table.cell(fill: hl)[*Yes (Best)*],
    [StudyGroup = C], [0.267], [0.053], [Tied (same partition)],
    [HomeworkDone = Yes], [0.300], [0.020], [],
  ),
  caption: [Summary of candidate splits for Level 2 (left branch)],
)

*Selected second level split: StudyGroup = A* with Weighted Gini = 0.267 and Gini Improvement = 0.053.

#pagebreak()

= Decision Tree

The two-level decision tree splits are:

+ *Level 1:* StudyHours #sym.lt.eq 6 (Weighted Gini = 0.160)
  - *Left (Yes):* 5 students (IDs 1,4,7,8,9) -- 1 Pass, 4 Fail #sym.arrow split further
  - *Right (No):* 5 students (IDs 2,3,5,6,10) -- 5 Pass, 0 Fail #sym.arrow *Leaf: Pass*

+ *Level 2 (Left branch):* StudyGroup = A (Weighted Gini = 0.267)
  - *Left (Yes, Group A):* 3 students (IDs 1,4,7) -- 1 Pass, 2 Fail #sym.arrow *Leaf: Fail* (Gini = 0.444)
  - *Right (No, Group C):* 2 students (IDs 8,9) -- 0 Pass, 2 Fail #sym.arrow *Leaf: Fail* (Gini = 0.000)

#let decision-fill = rgb("#d0e0ff")
#let leaf-fill = rgb("#d0f0d0")

#figure(
  canvas(length: 1cm, {
    import draw: *

    tree(
      (
        // Root
        [StudyHours #sym.lt.eq 6?\ 10 samples, 6P / 4F\ Gini = 0.480],
        // Left subtree (Hours <= 6)
        (
          [StudyGroup = A?\ 5 samples, 1P / 4F\ Gini = 0.320],
          // Left-Left leaf (Group A)
          [*Fail*\ 3 samples, 1P / 2F\ Gini = 0.444],
          // Left-Right leaf (Group != A)
          [*Fail*\ 2 samples, 0P / 2F\ Gini = 0.000],
        ),
        // Right leaf (Hours > 6)
        [*Pass*\ 5 samples, 5P / 0F\ Gini = 0.000],
      ),
      draw-node: (node, parent-node) => {
        let is-leaf = node.children == ()
        content(
          (),
          padding: 0.4,
          frame: "rect",
          stroke: 0.8pt + black,
          fill: if is-leaf { leaf-fill } else { decision-fill },
          node.content,
        )
      },
      draw-edge: (from, to, parent-node, child-node) => {
        line(from, to)
        let label = if child-node.n == 0 { [Yes] } else { [No] }
        content(
          (from, 50%, to),
          anchor: if child-node.n == 0 { "east" } else { "west" },
          padding: 0.2,
          label,
        )
      },
      direction: "down",
      grow: 3,
      spread: 4.5,
    )
  }),
  caption: [Decision tree constructed using Gini Index],
)

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, center, center, center),
    table.header(
      [*Node*], [*Condition*], [*Samples*], [*Distribution (P/F)*], [*Gini*],
    ),
    [Root], [StudyHours #sym.lt.eq 6?], [10], [6P, 4F], [0.480],
    table.hline(),
    [Right Leaf], [StudyHours > 6 #sym.arrow *Pass*], [5], [5P, 0F], [0.000],
    [Left Node], [StudyHours #sym.lt.eq 6, then StudyGroup = A?], [5], [1P, 4F], [0.320],
    table.hline(),
    [Left-Left Leaf], [Group = A #sym.arrow *Fail*], [3], [1P, 2F], [0.444],
    [Left-Right Leaf], [Group #sym.eq.not A #sym.arrow *Fail*], [2], [0P, 2F], [0.000],
  ),
  caption: [Decision tree node summary with Gini indices],
)
