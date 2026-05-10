---
name: git-commit-formatter
description: Format git commit messages according to AGENTS.md requirements for AI-generated code. Use this skill whenever you need to create commit messages for OSS updates, bug fixes, test fixes, or any code changes involving AI assistance. This skill ensures proper co-authorship attribution, correct message structure, and compliance with Open Liberty commit standards. Always use this when committing AI-generated code, creating commits for OSS dependency updates, formatting commit messages, or ensuring AGENTS.md compliance. Make sure to use this for every single commit that contains any AI-generated content.
---

# Git Commit Format Skill

## Purpose

Format git commit messages according to AGENTS.md requirements for AI-generated code in Open Liberty. Ensures proper co-authorship attribution and consistent commit message structure.

## Inputs

### Required Inputs
- **Commit Type**: Type of change being committed
  - Options: `version_update`, `bug_fix`, `test_fix`, `configuration_update`
- **Change Summary**: Brief description of what changed
  - Example: "Update Apache CXF to 3.5.9 for JAX-WS Core"
- **Change Details**: Detailed information about the changes
  - Example: List of updated bundles, preserved overlays, test status

### Optional Inputs
- **Files Modified**: List of key files changed
  - Default: Not included in commit message
- **Test Status**: Status of tests after changes
  - Default: Not included in commit message

## Outputs

**Artifact Location:** No artifacts generated

**Generated Content:**
- Formatted commit message text ready for `git commit -m`
- Verification checklist for commit message quality

## Steps

```
<Steps>
<Step>
Determine Commit Type and Template:
Based on the type of change, select appropriate template:

**Version Update Commit:**
```
Update {LIBRARY} to {VERSION} for {COMPONENT}

- Updated {COUNT} artifacts from {OLD_VERSION} to {NEW_VERSION}
- Updated {COUNT} bundles
- Preserved Liberty overlays in {KEY_FILES}
- All compilation successful
- All FAT tests passing

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**Bug Fix Commit:**
```
Fix {ISSUE} in {COMPONENT}

Root cause: {DESCRIPTION}

Solution:
- {FIX_1}
- {FIX_2}

Verified with {TEST_NAME} test suite.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**Test Fix Commit:**
```
Fix failing FAT test: {TEST_NAME}

Issue: {DESCRIPTION}

Changes:
- {CHANGE_1}
- {CHANGE_2}

Test now passes consistently.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**Configuration Update Commit:**
```
Update Maven coordinates for {LIBRARY} {VERSION}

Updated coordinates in:
- dev/cnf/oss_dependencies.maven ({COUNT} artifacts)
- dev/cnf/oss_ibm.maven ({COUNT} artifacts)
- {COUNT} dependent bundle files

All references updated from {OLD_VERSION} to {NEW_VERSION}.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```
</Step>

<Step>
Fill in Template Placeholders:
- Replace {LIBRARY} with library name (e.g., "Apache CXF")
- Replace {VERSION} with target version (e.g., "3.5.9")
- Replace {COMPONENT} with component area (e.g., "JAX-WS Core")
- Replace {COUNT} with actual counts
- Replace {OLD_VERSION} and {NEW_VERSION} with versions
- Replace {KEY_FILES} with important file names
- Replace {ISSUE}, {DESCRIPTION}, {FIX_N}, {CHANGE_N} with specifics
- Replace {TEST_NAME} with actual test name
</Step>

<Step>
Apply Formatting Guidelines:

**Title (First Line):**
- Keep under 50 characters
- Use imperative mood ("Update" not "Updated")
- Be specific about component/area
- Don't end with period
- Example: "Update Apache CXF to 3.5.9 for JAX-WS Core"

**Body (Middle Section):**
- Add blank line after title
- Wrap at 72 characters per line
- Use bullet points for lists
- Include relevant file names
- Mention test status
- Explain "why" not just "what"

**Footer (Last Section):**
- Add blank line before footer
- Include co-authorship line: `Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)`
- Use exact format from AGENTS.md
- No additional content after co-authorship line
</Step>

<Step>
Verify Commit Message Quality:
Run through checklist:
- [ ] Title is clear and under 50 chars
- [ ] Title uses imperative mood
- [ ] Blank line after title
- [ ] Body explains what and why
- [ ] Body wrapped at 72 chars
- [ ] Relevant files/components mentioned
- [ ] Test status included (if applicable)
- [ ] Blank line before footer
- [ ] Co-authorship line present and correct
- [ ] No typos or formatting issues
</Step>

<Step>
Create Git Commit:
Execute commit with formatted message:
    ```bash
    git add .
    git commit -m "Title

    Body with details.

    Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"
    ```

Or use multi-line format:
    ```bash
    git commit -m "Title" \
               -m "" \
               -m "Body line 1" \
               -m "Body line 2" \
               -m "" \
               -m "Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"
    ```
</Step>

<Step>
Verify Commit Created Correctly:
- View the commit:
    ```bash
    git log -1 --pretty=full
    ```
- Verify co-authorship line is present
- Check formatting is correct
- If issues found, amend commit:
    ```bash
    git commit --amend
    ```
</Step>
</Steps>
```

## Notes

### AGENTS.md Requirement

**CRITICAL**: All commits containing AI-generated code MUST end with:
```
Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

This is a mandatory requirement from AGENTS.md. Commits without this attribution are non-compliant.

### Multi-Commit Workflow

For large updates, create separate commits for logical units:

**Commit 1 - Maven Coordinates:**
```
Update Maven coordinates for Apache CXF 3.5.9

Updated 24 CXF artifacts in Maven dependency files.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**Commit 2 - Bundle Updates:**
```
Update CXF bundles to 3.5.9 for JAX-WS Core

Updated 11 bundles with version properties and overlays.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**Commit 3 - Test Fixes:**
```
Fix FAT tests for CXF 3.5.9 update

Resolved 3 test failures due to API changes.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

### Common Mistakes to Avoid

**❌ Missing Co-authorship:**
```
Update CXF to 3.5.9

Updated bundles and tests.
```

**✅ Correct Format:**
```
Update CXF to 3.5.9

Updated bundles and tests.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**❌ Vague Description:**
```
Fix stuff

Made some changes.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

**✅ Specific Description:**
```
Fix PolicyInInterceptor null pointer exception

Added null check for Liberty thread context in policy processing.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

### Example: Complete OSS Update Commit

```
Update Apache CXF to 3.5.9 for JAX-WS Core & Transport

Updated 11 bundles from CXF 3.5.5 to 3.5.9:
- com.ibm.ws.org.apache.cxf.cxf.core.3.2
- com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxws.3.2
- com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.3.2
- (8 more bundles)

Preserved Liberty overlays in:
- PolicyInInterceptor.java (null check for Liberty context)
- MTOMPolicyInterceptor.java (Liberty logging integration)

All compilation successful. All FAT tests passing.

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)
```

### Git Commands Reference

**Create Commit:**
```bash
git add .
git commit -m "Message here"
```

**Amend Last Commit:**
```bash
git commit --amend
```

**View Last Commit:**
```bash
git log -1 --pretty=full
```

**View Commit Message Only:**
```bash
git log -1 --pretty=%B