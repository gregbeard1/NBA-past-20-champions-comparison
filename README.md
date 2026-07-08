# NBA-past-20-champions-comparison
Data-driven comparison of the last 20 NBA champions using derived offensive/defensive ratings, visualizations, and tournament simulation.

# NBA Championship Analysis

## Overview

One of the biggest debates in basketball is determining which NBA championship team was truly the greatest. Comparing teams across different eras is difficult due to changes in pace, competition, rules, and league environment. This project develops a data-driven framework to objectively compare the last 20 NBA champions using derived team ratings and Monte Carlo simulation.

Using regular season and playoff game results, offensive and defensive ratings were estimated for each championship team relative to league average. These ratings were then used to analyze team performance, identify playoff trends, and simulate a tournament to crown the greatest NBA champion of the past two decades.

---

## Objectives

- Derive offensive, defensive, and overall ratings for each of the last 20 NBA champions.
- Compare regular season and playoff performance.
- Identify how championship teams were built (offense, defense, or balance).
- Visualize differences between championship teams.
- Simulate a tournament to determine the strongest champion using the derived ratings.

---

## Methodology

### Rating Model

Using Excel Solver, offensive and defensive ratings were estimated by minimizing the sum of squared errors between predicted and actual game scores.

The model estimated:

- Offensive Rating
- Defensive Rating
- League Average Scoring
- Home Court Advantage

To ensure ratings were comparable across seasons, league-average offensive and defensive ratings were constrained to zero. Overall rating was calculated as:

Overall Rating = Offensive Rating + Defensive Rating

Separate ratings were calculated for both the regular season and the playoffs.

---

### Tournament Simulation

The tournament simulation used the playoff ratings to compare champions across eras.

For every simulated game:

- Mean = Difference in Overall Ratings + Home Court Advantage (when applicable)
- Standard Deviation = 12 points (recommended in *Mathletics*)
- Game outcomes were generated using a normal distribution.

Simulation format:

- Play-in games: 1,000 simulations
- Tournament games: 5,000 simulations

The team winning the majority of simulations advanced to the next round.

---

## Visualizations

This project includes visualizations such as:

- Regular Season vs. Playoff Overall Ratings
- Playoff Offensive vs. Defensive Ratings
- Playoff Rating Improvements
- Team Rating Rankings
- Tournament Results

---

## Key Findings

- The **2025 Thunder** recorded the highest regular season overall rating.
- The **2017 Warriors** produced the highest playoff overall rating.
- Championship teams succeeded through a variety of team identities, including elite offense, elite defense, and balanced play.
- Many champions improved significantly during the playoffs compared to the regular season.
- The tournament simulation crowned the **2017 Golden State Warriors** as the greatest NBA champion of the last 20 years after defeating the **2026 New York Knicks** in the championship.

---

## Tools Used

- Microsoft Excel
- Excel Solver
- R
- ggplot2
- ggrepel
- Monte Carlo Simulation

---

## Future Improvements

Potential extensions of this project include:

- Expanding the analysis to include additional NBA champions from earlier eras.
- Comparing the strength of playoff opponents faced by legends such as Michael Jordan and LeBron James.
- Running simulations without home-court advantage.
- Testing alternative tournament formats, including round-robin group stages.
- Exploring the sensitivity of the model to different simulation parameters.

---

## Author

**Gregory Beard**

Master of Business Analytics | Sports Analytics | Data Visualization
