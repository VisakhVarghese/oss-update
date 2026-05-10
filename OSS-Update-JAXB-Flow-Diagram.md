# Team 14: Update-OSS Mode

## Why everyone says team 14 is the best team: 
- We're basically the '92 dream team. JAX-WS and JAX-RS in a webservices super group? Come on.
    - Adam Anderson
    - Berksan Ates
    - Thomas Johnson
    - Jim Kreuger
- When our powers combine, our open source dependencies form the jaxws-2.2 and jaxrs-2.1 features. 
- We always keep our features running on the very latest versions of our OSS dependencies. 
- That's right, we never leave overlays laying around in.
- We want to make all of our lives easier.

# Updating OSS Dependencies manually? 

![home-alone-woof-1048232258](https://github.ibm.com/user-attachments/assets/d8ea9274-6028-429a-8491-486e584439e4)

The update to-do list:

- [ ] **Got to find the new version**
- [ ] **Have to research the new version for breaking changes**
- [ ] **Have to find all the bundles that use it**
- [ ] **Find the overlays in bundles**
- [ ] **Download the source for the new version**
- [ ] **Compare the overlays with the new source**
- [ ] **You have to merge the changes in** 
- [ ] **You have to update the bundles** 
- [ ] **Fix compilation errors** 
- [ ] **Run our FATs**
- [ ] **Fix what you broke**
- [ ] **Copyright Updates**
- [ ] **Build a commit**
- [ ] **Build a PR**
- [ ] **You sure you didn't break zero migration?**
- [ ] **All the other hoops**

**If you're lucky, you'll get it all done in a day**


# Why not get Bob to write a mode to make Bob do the update for you?

That's 4D chess my friends. 

![aqjzgn](https://github.ibm.com/user-attachments/assets/fcce6f41-78ee-4bc3-b3d1-44d737494b53)


# The OSS-Update Mode.

OSS-writer mode is your get out of jail mode for Open Liberty dependency upgrades. It takes the tediusness out of upticking versions with all the bundle hunting, overlay updates, FAT test validation, and PR prep, then turns it into a clean, repeatable workflow. 

It can run preset-based updates for stuff like CXF, RESTEasy, and JAXB or do discovery work for brand-new libraries, so instead of manually piecing together every Maven coordinate, bnd tweak, and test impact, you get a mode that’s built to drive the whole update like it’s on rails. 


#### Flow chart for updating OSS with multiple bundles:

This diagram shows the process flow for updating JAXB from 4.0.1 to 4.0.7 using the OSS Update Mode.

```mermaid
flowchart TD
    %% User Actions
    U1[User: Activate Mode<br/>/mode oss-update]:::user
    U2[User: Request Update<br/>'Update JAXB to 4.0.7']:::user
    U3[User: Approve<br/>Overlay Skip]:::user
    U4[User: Review<br/>Changes]:::user
    U5[User: Push Branch<br/>git push]:::user
    
    %% Bob Orchestrator Actions
    B1[Bob: Detect JAXB Preset<br/>Load Configuration]:::bob
    B2[Bob: Update Maven Coordinates<br/>8 artifacts: 4.0.1 → 4.0.7]:::bob
    B3[Bob: Delegate to Subagent<br/>Use bnd-file-update-skill]:::bob
    B4[Bob: Orchestrate Subagents]:::bob
    B5[Bob: Verify All Steps Complete]:::bob
    B6[Bob: Delegate to Subagent<br/>Use git-commit-format-skill]:::bob
    
    %% Skills Referenced
    SK1[Skill: bnd-file-update-skill.md<br/>Update version properties]:::skill
    SK2[Skill: overlay-merge-skill.md<br/>Merge Liberty overlays]:::skill
    SK3[Skill: compilation-error-resolution-skill.md<br/>Fix build errors]:::skill
    SK4[Skill: git-commit-format-skill.md<br/>AGENTS.md format]:::skill
    
    %% Subagent Actions
    S1[Subagent: Research<br/>JAXB 4.0.7 Release Notes]:::subagent
    S2[Subagent: Check Overlays<br/>src/ empty → Skip]:::subagent
    S3[Subagent: Compile Bundle<br/>Reference: compilation-error-resolution-skill]:::subagent
    S4[Subagent: Run FAT Tests<br/>Reference: fat-test-executor]:::subagent
    S5[Subagent: Create JAXB Preset<br/>preset.yaml + 2 workflows]:::subagent
    
    %% Documentation
    D1[Documentation:<br/>tmp/jaxb-4.0.7-analysis.md]:::doc
    D2[Documentation:<br/>tmp/bundle/overlay-comparison.md<br/>skipped - no overlays]:::doc
    D3[Documentation:<br/>.bob/oss-presets/jaxb/]:::doc
    
    %% Flow
    U1 --> U2
    U2 --> B1
    B1 --> B2
    B2 --> B3
    B3 -.Reference.-> SK1
    B2 -.Create Subagent.-> S1
    S1 -.Generate.-> D1
    B3 --> B4
    B4 -.Create Subagent.-> S2
    S2 -.Reference.-> SK2
    S2 -.Prompt.-> U3
    S2 -.Generate.-> D2
    U3 --> S3
    S3 -.Reference.-> SK3
    S3 --> S4
    S4 --> B5
    B4 -.Create Subagent.-> S5
    S5 -.Generate.-> D3
    B5 --> U4
    B5 --> B6
    B6 -.Reference.-> SK4
    U4 --> U5
    
    %% Styling
    classDef user fill:#d5e8d4,stroke:#82b366,stroke-width:2px,color:#000
    classDef bob fill:#e1d5e7,stroke:#9673a6,stroke-width:2px,color:#000
    classDef subagent fill:#f8cecc,stroke:#b85450,stroke-width:2px,color:#000
    classDef doc fill:#fff2cc,stroke:#d6b656,stroke-width:2px,color:#000
    classDef skill fill:#dae8fc,stroke:#6c8ebf,stroke-width:2px,color:#000
```

## Legend

- **Green boxes**: User actions
- **Purple boxes**: Bob orchestrator actions
- **Red boxes**: Bob subagent actions (delegated tasks)
- **Yellow boxes**: Generated documentation
- **Solid arrows**: Sequential workflow
- **Dashed arrows**: Subagent delegation or documentation generation

#### Flow chart for updating OSS with multiple bundles:
```mermaid
flowchart TD
    %% Starting point
    B4[Bob: Orchestrate Subagents<br/>Process 3 bundles with overlays]:::bob
    
    %% Bundle 1 Processing
    S1A[Subagent 1: Check Overlays<br/>Bundle A - Has overlays]:::subagent
    S1B[Subagent 1: Download Source<br/>Bundle A - CXF 3.5.9]:::subagent
    S1C[Subagent 1: Compare<br/>Bundle A - 5 overlay files]:::subagent
    D1[Doc: tmp/bundle-a/<br/>overlay-comparison.md]:::doc
    U1[User: Review<br/>Bundle A Comparison]:::user
    
    %% Bundle 2 Processing
    S2A[Subagent 2: Check Overlays<br/>Bundle B - Has overlays]:::subagent
    S2B[Subagent 2: Download Source<br/>Bundle B - CXF 3.5.9]:::subagent
    S2C[Subagent 2: Compare<br/>Bundle B - 3 overlay files]:::subagent
    D2[Doc: tmp/bundle-b/<br/>overlay-comparison.md]:::doc
    U2[User: Review<br/>Bundle B Comparison]:::user
    
    %% Bundle 3 Processing
    S3A[Subagent 3: Check Overlays<br/>Bundle C - Has overlays]:::subagent
    S3B[Subagent 3: Download Source<br/>Bundle C - CXF 3.5.9]:::subagent
    S3C[Subagent 3: Compare<br/>Bundle C - 2 overlay files]:::subagent
    D3[Doc: tmp/bundle-c/<br/>overlay-comparison.md]:::doc
    U3[User: Review<br/>Bundle C Comparison]:::user
    
    %% Merge Phase
    B5[Bob: Verify All Comparisons<br/>Complete]:::bob
    
    S4A[Subagent 4: Merge Overlays<br/>Bundle A - Reference: overlay-merge-skill]:::subagent
    D4[Doc: tmp/bundle-a/<br/>overlay-merge-log.md]:::doc
    SK5[Skill: overlay-merge-skill.md]:::skill
    
    S5A[Subagent 5: Merge Overlays<br/>Bundle B - Reference: overlay-merge-skill]:::subagent
    D5[Doc: tmp/bundle-b/<br/>overlay-merge-log.md]:::doc
    
    S6A[Subagent 6: Merge Overlays<br/>Bundle C - Reference: overlay-merge-skill]:::subagent
    D6[Doc: tmp/bundle-c/<br/>overlay-merge-log.md]:::doc
    
    %% Compilation Phase
    B6[Bob: Verify All Merges<br/>Complete]:::bob
    
    S7[Subagent 7: Compile All Bundles<br/>Reference: compilation-error-resolution-skill]:::subagent
    S8[Subagent 8: Run FAT Tests<br/>Reference: fat-test-executor]:::subagent
    
    B7[Bob: All Steps Complete]:::bob
    
    %% Flow - Bundle 1
    B4 -.Create Subagent 1.-> S1A
    S1A --> S1B
    S1B --> S1C
    S1C -.Generate.-> D1
    S1C --> U1
    
    %% Flow - Bundle 2 (parallel)
    B4 -.Create Subagent 2.-> S2A
    S2A --> S2B
    S2B --> S2C
    S2C -.Generate.-> D2
    S2C --> U2
    
    %% Flow - Bundle 3 (parallel)
    B4 -.Create Subagent 3.-> S3A
    S3A --> S3B
    S3B --> S3C
    S3C -.Generate.-> D3
    S3C --> U3
    
    %% Convergence to merge phase
    U1 --> B5
    U2 --> B5
    U3 --> B5
    
    %% Merge phase - sequential per bundle
    B5 -.Create Subagent 4.-> S4A
    S4A -.Reference.-> SK5
    S4A -.Generate.-> D4
    S4A --> B6
    
    B5 -.Create Subagent 5.-> S5A
    S5A -.Reference.-> SK5
    S5A -.Generate.-> D5
    S5A --> B6
    
    B5 -.Create Subagent 6.-> S6A
    S6A -.Reference.-> SK5
    S6A -.Generate.-> D6
    S6A --> B6
    
    %% Compilation phase
    B6 -.Create Subagent 7.-> S7
    S7 --> S8
    S8 --> B7
    
    %% Styling
    classDef user fill:#d5e8d4,stroke:#82b366,stroke-width:2px,color:#000
    classDef bob fill:#e1d5e7,stroke:#9673a6,stroke-width:2px,color:#000
    classDef subagent fill:#f8cecc,stroke:#b85450,stroke-width:2px,color:#000
    classDef doc fill:#fff2cc,stroke:#d6b656,stroke-width:2px,color:#000
    classDef skill fill:#dae8fc,stroke:#6c8ebf,stroke-width:2px,color:#000
```

# Time Spent Updating Glassfish's JAXB? 

1. **Without Bob: 6-8 hours.**
2. **With the OSS-Update mode and a preset: 1.43 tokens, about 10 minutes.**
3. **Without preset: 15 and 2.21 with preset creation.**

***GET IT DONE 96% PERCENT FASTER!*** 

# Time spent updating Apache CXF?

1. **Without Bob: 1 week.**
2. **With the OSS-Update mode and a preset: 2.5 tokens, about 50 minutes.**
3. **With the OSS-Update mode but no preset: 5 tokens and about an hour and 10 minutes.** 

***GET IT DONE 98% FASTER!*** 


# What did we learn?

- [ ] Plan
- [ ] Plan
- [ ] Plan
- [ ] Then plan again...
- [ ] Skills are awesome
- [ ] Reduce context reduction
- [ ] You'll get differnces everytime, and verifying with the user at critical steps can really mitigate the behavior differences.

# How could we improve?

- [ ] Add a lecture subtask: where a Bob lectures us on using overlays in Open Liberty. 

![image_caf00dc1(3)4](https://github.ibm.com/user-attachments/assets/2b983fc9-f086-4fca-a589-6b759568a909)

