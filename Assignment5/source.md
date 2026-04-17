We have collected data for 10 students in Table 1, each student has 3 attributes (Study Hours, Study Group and Homework Done) and 1 result (Pass). Compute the Gini Index and the weighted Gini for two levels of data splitting to construct a decision tree, following these steps: 

    Decide the split criteria for the first decision level, the candidate criteria are provided in Table 2. 
    Then decide the split criteria for the next level in the decision tree – you decide the criteria (hint: you want to pick a different attribute)
    Construct and draw the decision tree (two levels based on step 1 and 2) and show each data splitting condition and its corresponding Gini Index

Requirements:

    Follow what we have done in class and shown in the lectures slides, clearly show how the Gini Indices and Weighted Gini Indices are computed for each criteria and how you select the split conditions.
    Write your solution clearly, type as much as you can
    Submit a PDF or word doc file.

Table 1: Data collection

| ID    |   Study Hours  |   Study Group  |   Homework Done  |   Pass  |
|-------|----------------|----------------|------------------|---------|
|   1   |   6            |   A            |   Yes            |   Yes   |
|   2   |   8            |   B            |   Yes            |   Yes   |
|   3   |   7            |   B            |   No             |   Yes   |
|   4   |   5            |   A            |   Yes            |   No    |
|   5   |   9            |   C            |   No             |   Yes   |
|   6   |   10           |   B            |   Yes            |   Yes   |
|   7   |   3            |   A            |   Yes            |   No    |
|   8   |   2            |   C            |   No             |   No    |
|   9   |   4            |   C            |   Yes            |   No    |
|   10  |   12           |   B            |   No             |   Yes   |

Table 2: Split criteria to consider for the first level of the decision tree

| Feature | Threshold | Split Criteria |
|---|---|---|
| StudyHours | 6 | StudyHours ≤ 6, vs > 6 |
| StudyHours | 7 | StudyHours ≤ 7, vs > 7 |
| StudyHours | 8 | StudyHours ≤ 8, vs > 8 |
| StudyGroup | A | StudyGroup from A, vs not A |
| StudyGroup | B | StudyGroup from B, vs not B |
| StudyGroup | C | StudyGroup from C, vs not C |
| HomeworkDone | Yes | HomeworkDone, vs not Done |
