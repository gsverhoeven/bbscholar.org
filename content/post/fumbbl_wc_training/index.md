---
title: 'Impact of WC3.0 ruleset changes on team popularity'
author: "Gertjan Verhoeven"
date: '2026-12-12'
summary: "How do coaches preparing for the 2027 World cup react to changes in the Rulespack? We use FUMBBL data from WC training games to find out."
slug: wc3.0_rulepack_changes
draft: no
categories:
- World Cup 2027
- Statistics
tags:
- R
- ggplot2
baseurl: https://bbscholar.org
image: wc_rulepack_banner.png
preview: no
---





How do coaches preparing for the 2027 World cup react to changes in the Rulespack? We use FUMBBL data from WC training games to find out. I look at changes from WC2.1 to WC3.0 (released on 28 October 2026). 

Dataset is ~ 2000 FUMBBL WC training games under WC2.1 rules (played august/sept/oct 2026), and ~2000 FUMBBL WC training games under WC3.0 rules (played nov/dec 2026). 

Spoiler: The changes in popularity are generally what would be expected from the ruleset changes. 

# How many games do we have?


```
## # A tibble: 2 × 2
##   wc_version n_games
##   <chr>        <dbl>
## 1 wc2.1         1868
## 2 wc3.0         2216
```
# What is the WC3.0 rulepack?

At the time of writing, this is what the current rulespack looks like.
However, with the GW FAQ from december 2026, and the new Night Goblin team, a new WC rulepack update is likely to come out soon.

![](wc3.0_rulepack.png)

# What changes were made?

Coach AndyDavo posted a nice overview of the changes on Discord. The overview shows changes in the World cup ruleset going from version 1 (may 2026) to 2.1 (July 27 2026) to 3.0 (28 oct 2026).

![](wc_ruleset_changes.png)

Using the information in this graph, I categorized the nerfs and buffs going from WC2.1 to WC3.0.

I transformed SPP to gold using 8 SPP = 30K (elite skill) and defined four categories:

* "big buff" as > 35K increase (cash+SPP).
* Increases between 0 and 35K are "buffs", 
* No change is well, no change.
* And a decrease in cash+SPP is a "nerf".




# Change in team popularity compared with ruleset changes

The graph shown below is our main result. Black dots are the percentage shares of games played with WC3.0 rulepack, grey dots are for WC2.1 rulepack. Increasing percentages are green, decreases are red. On the left the rulepack changes are summarized with "nerf", "no change", "buff" and "big buff".

<img src="{{< blogdown/postref >}}index_files/figure-html/unnamed-chunk-3-1.png" alt="" width="768" />

So what do we observe? Basically what one would expect. Big buffs are generally followed by an increase in team popularity.  Teams that go down in popularity either were nerfed or did not receive a buff.
Little effect is seen for the Stunty teams, with Goblins being an exception.

Curious what the next iteration of the Rulepack will be!
