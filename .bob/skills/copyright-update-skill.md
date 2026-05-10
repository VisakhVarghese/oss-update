---
name: copyright-updater
description: Update copyright years in modified files during code changes. Use this skill whenever you need to update IBM copyright headers in files that were modified during the current workflow. This skill ensures copyright years are updated only for files actually changed, preserves original copyright years, and maintains consistent header formats. Always use this when committing code changes, updating OSS dependencies, modifying source files, or preparing commits. CRITICAL RULE - Only update copyright in files that were actually modified during the workflow, never update unmodified files.
---

# Copyright Update Skill

## Purpose

Standardized procedure for updating copyright years in files that were modified during the current workflow. Ensures IBM copyright headers reflect the current year for changed files only.

## Inputs

### Required Inputs
- **Modified Files List**: List of files changed in current workflow
  - Source: `git diff --name-only HEAD` or `git diff --name-only --cached`
- **Current Year**: Year to update copyright to
  - Obtain dynamically: `date +%Y`
  - Example: `2026`

### Optional Inputs
- **File Type Filter**: Filter for specific file types
  - Example: `*.java`, `*.xml`, `*.properties`
  - Default: All files with copyright headers

## Outputs

**Artifact Location:** No artifacts generated (direct file modifications)

**Modified Files:**
- All files in git diff that contain IBM copyright headers
- Copyright year updated to current year (obtained via `date +%Y`)

**Verification:**
- Git diff showing copyright year changes
- Count of files updated
- Confirmation that only modified files were updated

## Steps

```
<Steps>
<Step>
Identify Modified Files:
- Get list of all files modified in current workflow:
    ```bash
    # Get list of all modified files
    git diff --name-only HEAD
    
    # Or for staged files
    git diff --name-only --cached
    ```
- Store list for processing
- Report count of modified files found
</Step>

<Step>
Filter Files with Copyright Headers:
- Check each modified file for IBM copyright header:
    ```bash
    # Check if file has copyright header
    grep -l "Copyright (c)" $(git diff --name-only HEAD)
    ```
- Create list of files that need copyright updates
- **CRITICAL**: Only include files that:
  1. Were actually modified in this workflow (in git diff)
  2. Have existing IBM copyright headers
- Report count of files with copyright headers
</Step>

<Step>
Update Copyright Year in Each File:
For each file with copyright header:

**Open Liberty uses two copyright formats:**

**Format 1 - With "(c)":**
```
Copyright (c) YYYY, ZZZZ IBM Corporation
```

**Format 2 - Without "(c)", with "and others":**
```
Copyright YYYY, ZZZZ IBM Corporation and others.
```

Where:
- `YYYY` = Original year (e.g., 2015) - NEVER CHANGE THIS
- `ZZZZ` = Last update year (e.g., 2024) - UPDATE THIS TO CURRENT YEAR

**Using sed (macOS):**
    ```bash
    # Get current year dynamically
    CURRENT_YEAR=$(date +%Y)
    
    # Update single file - both formats
    sed -i '' "s/Copyright (c) \([0-9]*\), [0-9]* IBM Corporation/Copyright (c) \1, $CURRENT_YEAR IBM Corporation/" file.java
    sed -i '' "s/Copyright \([0-9]*\), [0-9]* IBM Corporation and others\./Copyright \1, $CURRENT_YEAR IBM Corporation and others./" file.java
    
    # Update all modified Java files - both formats
    for file in $(git diff --name-only HEAD | grep '\.java$'); do
      sed -i '' "s/Copyright (c) \([0-9]*\), [0-9]* IBM Corporation/Copyright (c) \1, $CURRENT_YEAR IBM Corporation/" "$file"
      sed -i '' "s/Copyright \([0-9]*\), [0-9]* IBM Corporation and others\./Copyright \1, $CURRENT_YEAR IBM Corporation and others./" "$file"
    done
    ```

**Using sed (Linux):**
    ```bash
    # Get current year dynamically
    CURRENT_YEAR=$(date +%Y)
    
    # Update single file (no '' after -i on Linux) - both formats
    sed -i "s/Copyright (c) \([0-9]*\), [0-9]* IBM Corporation/Copyright (c) \1, $CURRENT_YEAR IBM Corporation/" file.java
    sed -i "s/Copyright \([0-9]*\), [0-9]* IBM Corporation and others\./Copyright \1, $CURRENT_YEAR IBM Corporation and others./" file.java
    ```

**CRITICAL RULES:**
1. **Preserve Original Year**: Never change the first year (YYYY) in the range
2. **Modified Files Only**: Only update files in git diff - never update unmodified files
3. **Keep Format**: Maintain existing copyright header format
</Step>

<Step>
Verify Updates:
- Check copyright changes in git diff:
    ```bash
    # View copyright changes
    git diff | grep "Copyright"
    
    # Count updated files
    git diff | grep "Copyright" | wc -l
    
    # View full context of copyright headers
    git diff | grep -A 5 "Copyright"
    ```
- Verify each file:
  - Original year preserved
  - End year updated to current year
  - Both copyright formats handled correctly
  - No unmodified files were changed
- Report count of files updated

**CRITICAL VERIFICATION:**
- Review the git diff output carefully
- Ensure copyright headers match Open Liberty guidelines:
  - Format 1: `Copyright (c) YYYY, ZZZZ IBM Corporation`
  - Format 2: `Copyright YYYY, ZZZZ IBM Corporation and others.`
- Verify no "IBM Confidential" text appears (Open Liberty files must NOT be confidential)
- Check that non-IBM copyright headers were preserved (if any existed)
</Step>

<Step>
Run Final Checklist:
Before committing, verify:
- [ ] Identified all modified files (git diff)
- [ ] Filtered files with copyright headers
- [ ] Obtained current year dynamically (date +%Y)
- [ ] Updated end year to current year
- [ ] Preserved original year in all files
- [ ] Handled both copyright formats (with/without "(c)")
- [ ] Verified changes with git diff
- [ ] **CRITICAL**: No unmodified files updated
- [ ] **CRITICAL**: No "IBM Confidential" in Open Liberty files
- [ ] Non-IBM copyright headers preserved (if any)
- [ ] Copyright updates will be in same commit as code changes

**FINAL MANUAL REVIEW REQUIRED:**
Double-check the git diff output against the current Open Liberty copyright guidelines:
- https://github.com/OpenLiberty/open-liberty/blob/release/CONTRIBUTING.md
- Ensure all copyright headers follow the Eclipse Public License 2.0 format
- Verify SPDX-License-Identifier is present: `SPDX-License-Identifier: EPL-2.0`
- Confirm no confidential markings exist
</Step>
</Steps>
```

## Notes

### CRITICAL RULE

**Only update copyright in files that were actually modified during the workflow.**

This means:
- ✅ DO update files in `git diff --name-only HEAD`
- ❌ DON'T update files not in git diff
- ❌ DON'T bulk update all files in a directory
- ❌ DON'T update files "just in case"

The copyright year reflects when the file was last modified. Updating copyright on unmodified files is incorrect.

### Common Scenarios

See `references/copyright-examples.md` for detailed examples of:
- Copyright header formats for Java, XML, and Properties files
- Scenario 1: New File (No Existing Copyright)
- Scenario 2: File Last Updated This Year
- Scenario 3: File Last Updated Previous Year
- Scenario 4: File Never Modified Since Creation
- Automated update script

### Quick Reference

**Open Liberty has two copyright formats:**

**Format 1 - Pattern to Find:**
```
Copyright (c) YYYY, ZZZZ IBM Corporation
```
**Pattern to Replace:**
```
Copyright (c) YYYY, $CURRENT_YEAR IBM Corporation
```

**Format 2 - Pattern to Find:**
```
Copyright YYYY, ZZZZ IBM Corporation and others.
```
**Pattern to Replace:**
```
Copyright YYYY, $CURRENT_YEAR IBM Corporation and others.
```

**Key Points:**
- Keep `YYYY` (original year) unchanged
- Update `ZZZZ` (last update year) to current year (use `date +%Y`)
- Handle both copyright formats
- Only process files in git diff

### Verification Commands

**View copyright changes:**
```bash
git diff | grep "Copyright"
```

**View full copyright headers with context:**
```bash
git diff | grep -A 5 "Copyright"
```

**Count updated files:**
```bash
git diff | grep "Copyright" | wc -l
```

**Verify specific file:**
```bash
head -20 path/to/file.java | grep "Copyright"
```

**Check for IBM Confidential (should return nothing for Open Liberty):**
```bash
git diff | grep -i "confidential"
```

**Verify SPDX identifier present:**
```bash
git diff | grep "SPDX-License-Identifier"
```

### Important Notes

1. **Preserve Original Year**: Never change the first year in the range
2. **Modified Files Only**: Don't update files not touched in this workflow
3. **Both Formats**: Handle both copyright formats (with/without "(c)")
4. **Verify Before Commit**: Review copyright changes in git diff
5. **Manual Review Required**: Always double-check against current Open Liberty guidelines
6. **No Confidential**: Open Liberty files must NOT contain "IBM Confidential"
7. **SPDX Required**: Ensure `SPDX-License-Identifier: EPL-2.0` is present
8. **Consistent Format**: Maintain existing copyright header format
9. **Include in PR**: Copyright updates should be in same commit as code changes
10. **Keep non-IBM headers**: Preserve any non-IBM headers in the file. Do not remove them.

### Reference Documentation

Always verify copyright updates against the official Open Liberty guidelines:
- **Contributing Guide**: https://github.com/OpenLiberty/open-liberty/blob/release/CONTRIBUTING.md
- **Copyright Section**: Review the copyright header requirements
- **EPL-2.0 License**: https://www.eclipse.org/legal/epl-2.0/