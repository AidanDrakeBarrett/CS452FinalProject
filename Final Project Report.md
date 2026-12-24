# Final Project

## Summary

My project idea was to create a Fallout 4 lookup database for all of the weapon and armor base types in the game and their statistics along with all of their modifications and how those modifications will change the statistics. Players can look up a weapon or armor type with certain modifications to see what the result would be. I also wanted to implement a weapons cache that would allow a player to store weapons in a cache in one place in the game and open any cache in the game to find his weapons.

## Architecture

![architecture](Fallout4WeaponsMod.png)

## Key Learnings

From this I learned about using different tools together to perform the same goal. I had to work with the Fallout 4 Creation Kit (the game engine used to make Fallout 4 mods), FO4Edit, Papyrus scripts (the scripting language used in Fallout 4's engine), and Pascal scripts. Usually I seldom need to use more than one development tool to make something.

I learned about data scraping. FO4Edit is a special program that can read asset records from the game, since those are not accessible the Creation Kit. I had to use a Pascal script to read all of the weapon types from FO4Edit as well as derive any additional statistics that I wanted. This is also the first time I have worked with a data scraper that was not just parsing a data table, it had to read all of the files in FO4Edit, and determine if they were a weapon or weapon modification, and then read the right data fields. Data scraping takes special tools and can not be handwaved as something a programmer can write a script for.

The third key learning I had was that building on other people's code bases is tricky and messy. I already knew that using papers on computational theory and algorithms was already difficult. I did not realize it also applied to code that has already been deployed. A lot of the code for the game was either inaccessible or obscured behind poor documentation. I had to use ChatGPT to get help understanding the workflows in for this project.

## AI

I did not add AI into my project as a feature, but I did use ChatGPT to help me figure out how to go about designing the code and implementing a workflow for this project. I did also use some AI-generated code, but only after verifying it and ensuring I could correctly make alterations of my own.

## Why This Project Interests Me

This project is interesting to me because I like collecting weapons in Fallout 4. I also find that Fallout 4's weapons have a lot of statistics, but they are not explained very well. For instance, I discovered during this project that the fire rate the game gives for every weapon is actually how many shots can be fired in ten seconds, not in one second. I wanted to make something that had more useful data lookups and even displayed statistics that I usually have to derive by hand.

I was not able to finish this project all the way.