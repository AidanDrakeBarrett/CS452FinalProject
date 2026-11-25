# Weapon Cache Mod

## Summary:

This will be a weapons and armor management mod that will track every weapon and piece of armor in the player's inventory or in his Cache. The Cache will be a storage container that has a static inventory. If you open a Cache in one place, it will have the same contents as a Cache in any other place. There will also be a lookup encyclopedia of all weapons and armors, with all possible upgrades, with all of the effects that those upgrades have on a given item.

## ERD

![entity relationship diagram](FalloutWeaponsMod.png)

## System Design

The system design depends primarily on the engine for Fallout 4. I will be using a standard mod SDK for this.

## Goals

With no particular timeline (I am being serious, giving myself specific windows of time that these smaller tasks have to be done will be counter-productive, which is also why I never plan my day beyond appointment times and a TODO list, but anyways):

- Learn Creation Engine modding tools

- Learn how data is already stored within the game engine

- Implement lookups and calculations

- Implement interface

- Test

- Push to production on GitHub (this will be opensource)