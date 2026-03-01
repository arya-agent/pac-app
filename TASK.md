# PAC App - iOS App for Precision Arts Challenge Dance Competition

Build a full iOS app using XcodeGen for the Precision Arts Challenge (PAC) dance competition at Sioux City Orpheum, March 6-8, 2026.

## Schedule Data

### Friday March 6, 2026 (Start: 3:00 PM)
- 4:48 PM - #126 "Shake It Up" - Annie Badgley, Kadence Baetsle, Nora Corning
- Awards - Mini Solo, D-T / Petite Solo, D-T
- 5:12 PM - #205 "All I Ask" - Rory Douglas
- 6:07 PM end
- 6:19 PM - #209 "I'm Legit" - Zoey Olsen
- 7:31 PM PAC Break
- 8:21 PM PAC Attack Call Back - Senior
- 8:31 PM Awards - Senior Solo

### Saturday March 7, 2026 (Start: 8:00 AM)
- 8:36 AM - #302 "Cruella" - Cece Schealler
- 8:39 AM - #303 "Girls" - Ava Turnball
- 8:48 AM - #306 "Mama, I'm A Big Girl Now" - Grace Clark, Makenzie Mulford, Evelynn Tingwald
- 9:00 AM - #310 "These Boots Are Made For Walking" - Lillian Thygesen
- 9:15 AM - #315 "Get Up" - Callie Loftus
- 9:18 AM - #316 "The Middle" - Sydney Wessels
- 9:33 AM - #321 "Wildside" - Grace Clark
- 9:36 AM - #322 "No One" - Kacedy Keller
- 9:39 AM PAC Break
- 10:05 AM - #330 "I Hope You Dance" - Evelyn Johnson
- 10:08 AM - #331 "Whodunit" - Mae Harshbarger
- 10:11 AM - #332 "The Real Slim Shady" - Savannah Schaffer
- 10:35 AM PAC Break
- 11:13 AM PAC Attack Call Back - Junior
- 11:23 AM Awards - Junior Solo, D-T
- 12:30 PM - #408 "Loco Papi" - Kacedy Keller, Callie Loftus, Eden Petersen, Savannah Schaffer, Lillian Thygesen
- 12:50 PM - #414 "Elevator" - Hannah Boes, Avery Brandt, Chloe Long, Seneca Steele
- 1:04 PM - #418 "Purple Hat" - Evelyn Johnson, Callie Loftus, Cece Schealler, Lillian Thygesen, Ava Turnball, Sydney Wessels
- 1:11 PM - #420 "Like This" - Kinley Baetsle, Hannah Boes, Avery Brandt, Chloe Long, Madelyn Nelson, Eden Petersen, Savannah Schaffer
- 1:20 PM PAC Break
- 1:39 PM - #427 "Time" - Lily Badgley, Hannah Boes, Avery Brandt, Rory Douglas, Evelyn Johnson, Kacedy Keller, Avian Landers, Chloe Long, Zoey Olsen, Savannah Schaffer, Joshua Schellekens, Ayannah Schellekens, Seneca Steele, Ava Turnball, Sydney Wessels
- 2:38 PM PAC Break
- 3:00 PM - #448 "The Baddies" - Kadence Baetsle, Isabella Bennett, Grace Clark, Mae Harshbarger, Makenzie Mulford, Marley Schaffer, Cece Schealler, Evelynn Tingwald
- 3:49 PM PAC Break
- 5:22 PM PAC Attack Challenge - 12 & Under
- 6:02 PM Awards - Mini Groups/Petite Groups, Junior Groups, Pre-Teen Groups
- 6:42 PM - #500 "Powerpuff Girls" - Marley Schaffer, Ayannah Schellekens, Seneca Steele
- 7:06 PM - #508 "Move" - Chloe Long
- 7:12 PM - #510 "Took The Night" - Seneca Steele
- 7:15 PM - #511 "Call Me" - Kinley Baetsle, Madelyn Nelson
- 7:18 PM - #512 "Gnarly" - Eden Petersen
- 7:39 PM PAC Break
- 8:50 PM PAC Break
- 9:34 PM PAC Attack Call Back - Pre-Teen
- 9:44 PM Awards - Pre-Teen Solo, D-T

### Sunday March 8, 2026 (Start: 9:00 AM)
- 9:36 AM - #602 "I'm It" - Avery Brandt
- 9:51 AM - #607 "Somebody To Love" - Lily Badgley
- 12:24 PM PAC Attack Call Back - Teen
- 12:34 PM Awards - Teen Solo
- 3:08 PM PAC Break
- 3:46 PM PAC Break
- 4:26 PM - #750 "East Coast Vs. West Coast" - Lily Badgley, Avian Landers
- 5:02 PM PAC Break
- 6:13 PM PAC Attack Challenge - 13 & Up
- 6:53 PM Awards - Teen D-T, Groups / Senior D-T, Groups

## App Features Required

1. **Schedule View** - Browse all performances by day, with time, number, song name, and performers
2. **Performer Search** - Search/filter by dancer name to see their performances
3. **Message Thread** - Group chat/message board (Firebase or local-first with CloudKit sync)
4. **Photo Sharing** - Share photos within the app (camera + gallery picker, photo feed)
5. **Notifications** - Notify when a favorite performer's act is coming up soon
6. **Favorites** - Star/bookmark performances or performers
7. **"Now Playing"** - Show what's currently on stage based on time

## Tech Stack

- **Language:** Swift (SwiftUI)
- **Project generation:** XcodeGen (project.yml)
- **Backend:** Firebase (Firestore for messages + photos, Auth for login) OR CloudKit (simpler, Apple native)
- **Minimum iOS:** 17.0
- **Architecture:** MVVM

## Git Instructions

- After each logical commit, add co-author trailer:
  ```
  Co-authored-by: solsen300 <solsen300@gmail.com>
  ```
- Make commits meaningful and descriptive

## Deliverables

1. `project.yml` for XcodeGen
2. Full SwiftUI source code
3. All features implemented
4. README with setup instructions
5. At least 3 logical git commits with co-author trailer

When completely finished, run: openclaw system event --text "Done: PAC iOS app built with schedule, messaging, photo sharing, and more" --mode now
