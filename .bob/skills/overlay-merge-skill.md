---
name: liberty-overlay-merger
description: Merge Liberty overlays with upstream OSS source code during version updates. Use this skill whenever you need to preserve Liberty-specific modifications (marked with "// Liberty Change" comments) when updating OSS dependencies like Apache CXF, RESTEasy, JAXB, or any other library. This skill is essential for maintaining Liberty customizations during OSS updates, handling overlay conflicts, re-applying Liberty changes to new upstream code, and ensuring Liberty markers are preserved. Always use this when merging Liberty modifications with new OSS versions, dealing with overlay files, or working with "// Liberty Change" markers.
---

# Liberty Overlay Merge Skill

## Purpose

Step-by-step procedure for merging Liberty overlays (Liberty-specific modifications) with upstream OSS source code during version updates. Ensures Liberty customizations are preserved when updating to new OSS library versions.

## Inputs

### Required Inputs
- **Bundle Name**: Name of the Liberty bundle being updated
  - Example: `com.ibm.ws.org.apache.cxf.cxf.core.3.2`
- **Overlay Comparison Document**: Path to comparison document from previous step
  - Location: `tmp/{bundle-name}/overlay-comparison.md`
- **Old Source Location**: Path to current Liberty source with overlays
  - Location: `dev/{bundle-name}/src/`
- **New Source Location**: Path to new upstream source
  - Location: `tmp/{bundle-name}/src/`

### Optional Inputs
- **Merge Log Path**: Path to document merge decisions
  - Default: `tmp/{bundle-name}/overlay-merge-log.md`

## Outputs

**Artifact Location:** `tmp/{bundle-name}/`

**Generated Files:**
- `overlay-merge-log.md` - Detailed log of merge decisions and actions taken

**Modified Files:**
- `dev/{bundle-name}/src/**/*.java` - Source files with Liberty overlays re-applied to new upstream code

**Verification:**
- All `// Liberty Change` markers present in merged files
- Git diff showing preserved Liberty modifications
- Confirmation that upstream improvements are retained

## Steps

```
<Steps>
<Step>
Read Overlay Comparison Document:
- Load comparison document from `tmp/{bundle-name}/overlay-comparison.md`
- Identify all files with Liberty overlays
- Review documented Liberty changes for each file
- Review documented upstream changes for each file
- Understand merge strategy for each file
</Step>

<Step>
Identify All Overlay Files:
- Search for Liberty Change markers in current source:
    ```bash
    grep -r "// Liberty Change" dev/{bundle-name}/src/
    ```
- Create list of all files requiring merge
- Verify list matches files in comparison document
- Report count of overlay files found
</Step>

<Step>
Merge Each Overlay File:
For each file with Liberty overlays:

1. Copy new upstream file to Liberty location:
    ```bash
    cp tmp/{bundle-name}/src/path/to/File.java dev/{bundle-name}/src/path/to/File.java
    ```

2. Re-apply each Liberty change:
   - Locate equivalent code context in new file
   - Apply Liberty modification at correct location
   - Preserve or update `// Liberty Change` marker
   - Adapt change if upstream code structure changed

3. Verify Liberty markers present:
    ```bash
    grep "// Liberty Change" dev/{bundle-name}/src/path/to/File.java
    ```

4. Document merge decision in merge log
</Step>

<Step>
Handle Common Merge Patterns:

**Pattern 1 - Line Number Shift:**
- Liberty change was at line 100, upstream added code at line 50
- Find equivalent code context, apply change at new line number

**Pattern 2 - Method Signature Change:**
- Liberty modified method, upstream changed signature
- Update Liberty change to match new signature, preserve logic

**Pattern 3 - Code Refactoring:**
- Upstream refactored code that Liberty modified
- Apply Liberty logic to refactored code structure

**Pattern 4 - New Upstream Feature:**
- Upstream added feature that conflicts with Liberty change
- Evaluate if Liberty change still needed, adapt or remove
</Step>

<Step>
Verify All Liberty Changes Preserved:
- Check each merged file for `// Liberty Change` markers
- Verify count matches original overlay count
- Review git diff to confirm Liberty modifications present
- Ensure no Liberty changes were lost during merge
- Verify upstream improvements are retained
</Step>

<Step>
Document Merge Decisions:
- Create or update `tmp/{bundle-name}/overlay-merge-log.md`
- Document each file merged
- Document merge strategy used for each Liberty change
- Note any conflicts or issues encountered
- Record any Liberty changes that were removed or modified
</Step>

<Step>
Run Verification Checklist:
- [ ] All `// Liberty Change` markers present in merged files
- [ ] Liberty modifications functionally equivalent to original
- [ ] No syntax errors introduced
- [ ] Upstream improvements preserved
- [ ] Merge decisions documented in overlay-merge-log.md
- [ ] Git diff reviewed and approved
</Step>
</Steps>
```

## Notes

### Liberty Change Marker Format

**Standard Format:**
```java
// Liberty Change - [Brief description]
// Original code: [what was changed]
// Reason: [why it was changed]
```

**Example:**
```java
// Liberty Change - Add null check for thread context
// Original code: return threadContext.getValue();
// Reason: Liberty may have null thread context in certain scenarios
if (threadContext == null) {
    return getDefaultValue();
}
return threadContext.getValue();
```

### Diff Interpretation

**Reading diff output:**
```diff
< Old line (Liberty version)
---
> New line (Upstream version)
```

**Focus areas:**
- Lines with `// Liberty Change` markers
- All lines between `// Liberty Change Start` and `// Liberty Change End` markers
- Surrounding context (5-10 lines before/after)
- Method signatures and class structure

### Common Pitfalls

1. **Losing Liberty markers** - Ensure all markers copied to new file
2. **Incomplete re-application** - Verify entire Liberty change applied, not just part
3. **Context mismatch** - Ensure Liberty change applied in correct code context
4. **Forgetting to document** - Always document merge decisions in merge log

### Overlay Comparison Document Format

The comparison document from the previous step should contain:
```markdown
# Overlay Comparison for {bundle-name}

## File: path/to/File.java

### Liberty Changes (Current)
- Line 45: Added null check for Liberty compatibility
- Line 120: Modified exception handling for Liberty logging

### Upstream Changes (New Version)
- Line 50: Refactored method signature
- Line 125: New exception type introduced

### Merge Strategy
1. Copy new upstream file
2. Re-apply Liberty null check at new location (line 47)
3. Update exception handling to use new exception type
4. Preserve Liberty logging integration