# Part 13 — Postmortem

## 1. Task ratings and evidence

| Task | Rating | Specific prompt-log evidence | My contribution |
|---|---|---|---|
| 1. Brainstorming research questions | Strong partner | Entries 4, 6 and 7 — Dec. 17. Discussed possible research directions and weather predictors. | I chose the air quality management official as the decision-maker and helped establish the direction of the project. |
| 2. Refining the problem statements | Strong partner | Entries 85, 87, 90 and 91 — Dec. 23. Reviewed and finalized the three problem statements. | I wrote, revised and approved the final statements. |
| 3. Searching for data | Strong partner | Entries 19–21 — Dec. 17. EPA and NOAA downloads encountered problems. | I supplied archived data files and downloaded missing source dictionaries. |
| 4. Checking data viability | Useful with supervision | Entries 9, 21 and 23 — Dec. 17. Checked dataset suitability, missing values and date matching. | I considered whether the data could answer the research questions and approved moving forward. |
| 5. Collecting data and recording provenance | Strong partner | Entries 20 and 21 — Dec. 17; entries 93 and 94 — Dec. 23. Reviewed source files, documentation and licensing. | I provided the original files and approved the source-specific documentation changes. |
| 6. Cleaning and preprocessing | Strong partner | Entries 21–25 — Dec. 17–18. Reviewed missing values, variable selection, units and cleaning decisions. | I approved the cleaning decisions and the way unhealthy days were defined. |
| 7. Building the codebook | Strong partner | Entries 24 and 25 — Dec. 18. Created and checked the 23-variable codebook. | I asked for explanations of the variables and confirmation of the unhealthy-day definition. |
| 8. Exploratory analysis | Strong partner | Entries 26, 28, 30 and 39 — Dec. 18–20. Reviewed EDA requirements, expectations and results. | I corrected the EDA plan, wrote interpretations and independently checked six statistics in Excel. |
| 9. Prototyping the visualizations | Useful with supervision | Entries 40 and 41 — Dec. 20; entry 58 — Dec. 21. Reviewed figures and title changes. | I established figure expectations, reviewed the visuals and approved title changes. |
| 10. The interactive HTML report | Strong partner | Entries 110–123 — Dec. 24. Built, tested and published the interactive report. | I selected controls, questioned the workflow when it became inefficient and helped complete the publishing process. |
| 11. Regression models | Strong partner | Entries 65–78 — Dec. 22. Selected predictors, fitted models and reviewed results. | I approved the predictors, provided expectations and reviewed the model interpretations and limitations. |
| 12. Version control and GitHub | Useful with supervision | Entry 11 — Dec. 17; entries 114, 117, 121 and 122 — Dec. 24. Addressed the missing prompt log and publication difficulties. | I identified the missing prompt log, authorized publication and assisted with authentication. |
| 13. The replication package | Strong partner | Entry 79 — Dec. 22; entries 80–82 and 95 — Dec. 23. Built and tested the reproduction package. | I required testing, reviewed the README and approved the documented updates. |
| 14. The static report in LaTeX | Strong partner | Entry 96 — Dec. 23; entries 97–109, 115 and 123 — Dec. 24. Assembled and formatted the report. | I wrote and approved the report sections and authorized the final formatting decisions. |
| 15. Preparing the presentation | Strong partner | Entries 120, 121 and 123 — Dec. 24. Prepared the storyboard and 14-slide presentation. | I confirmed the presentation requirements and recording cancellation and authorized completion. |

I rated 12 tasks as Strong partner and 3 as Useful with supervision. I did not give any task the lowest rating because I was always able to eventually achieve my goals. I still experienced problems and delays, but I felt that the assistant ultimately helped me complete the work in each area.

## 2. Reflection questions

### 1. Where was the assistant the strongest partner, and why?

The assistant was strongest when helping with the technical parts of the project, especially writing and running the R scripts. I could explain what I wanted in normal language, and it could turn those instructions into working code. It helped connect the data, clean it, run checks, create visualizations and build the models. Entries 65–78 also show how it helped develop the regression models using the predictors I approved. I would have struggled to complete this amount of technical work on my own in the time available. I still had to make decisions about the project and review the results, but the assistant made the technical work much more manageable.

### 2. Where did it leave the most to be desired, and what did it cost you?

The biggest challenge was that the process sometimes became repetitive and inefficient. There were times when we spent too much time reviewing work that had already been checked instead of moving forward. Entries 111 and 121 show my concerns about the workflow and the amount of time being spent. This became frustrating because I wanted to finish the project without constantly reopening completed sections. It also made it harder to keep track of what was actually left to do. I learned that using an assistant does not automatically make a project faster. I still needed to set limits, give clear instructions and recognize when something was finished.

### 3. Describe one mistake you caught and one mistake you nearly missed.

One mistake I caught was that the prompt log had not been properly maintained. In Entry 11, I asked whether the assistant was tracking everything because I realized that not keeping a prompt log could create a problem with the assignment requirements. Another issue involved the exploratory analysis. In Entry 26, I identified that the EDA questions did not cover both required outcomes. These experiences showed me that I could not assume the assistant would catch every requirement or mistake.

### 4. How did your prompts change from the beginning to the end of the project?

My prompts became more specific as I learned what information the assistant needed. In Entry 6 on December 17, I wrote, "i meant the data set variation between observed weather conditions or hisotorical weather forcasts". At that point, I was still trying to clarify the direction of the project. By Entry 65 on December 22, I was more specific when I approved the predictors for both models: "I approve the four proposed predictors for both models:" The difference was that my later prompts were more direct and focused on specific decisions. I became better at explaining what I wanted instead of relying on the assistant to figure out the direction by itself.

### 5. What can you do now that you could not do before, and what would you still struggle to do without an assistant?

I am more comfortable understanding how a data project is organized and how different parts connect. I can develop research questions, think about what a decision-maker needs, review results and make decisions about what should be included. I also independently checked six descriptive statistics in Excel, which helped me feel more confident that I understood some of the results. However, I would still struggle to write and troubleshoot all the R scripts, build the regression models and create the reports without assistance. I understand more about the process now, but I would not be able to complete the same technical work as quickly by myself.

### 6. What advice would you give a student taking this course next term?

Start early and keep your work organized because the project has more steps than you might expect. Use AI as a partner, but make sure you understand the decisions and check the results instead of accepting everything automatically. Be specific with your instructions and recognize when a task is finished so you can keep moving forward.
