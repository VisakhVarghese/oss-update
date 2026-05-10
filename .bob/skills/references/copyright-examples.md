# Copyright Header Examples

This document contains examples of copyright headers for different file types in Open Liberty.

## Java Files

```java
/*******************************************************************************
 * Copyright (c) 2015, 2026 IBM Corporation and others.
 * All rights reserved. This program and the accompanying materials
 * are made available under the terms of the Eclipse Public License 2.0
 * which accompanies this distribution, and is available at
 * http://www.eclipse.org/legal/epl-2.0/
 * 
 * SPDX-License-Identifier: EPL-2.0
 *******************************************************************************/
```

## XML Files

```xml
<!--
    Copyright (c) 2015, 2026 IBM Corporation and others.
    All rights reserved. This program and the accompanying materials
    are made available under the terms of the Eclipse Public License 2.0
    which accompanies this distribution, and is available at
    http://www.eclipse.org/legal/epl-2.0/
    
    SPDX-License-Identifier: EPL-2.0
-->
```

## Properties Files

```properties
###############################################################################
# Copyright (c) 2015, 2026 IBM Corporation and others.
# All rights reserved. This program and the accompanying materials
# are made available under the terms of the Eclipse Public License 2.0
# which accompanies this distribution, and is available at
# http://www.eclipse.org/legal/epl-2.0/
# 
# SPDX-License-Identifier: EPL-2.0
###############################################################################
```

## Common Scenarios

### Scenario 1: New File (No Existing Copyright)
**Action:** Add full copyright header with current year only

```java
/*******************************************************************************
 * Copyright (c) 2026 IBM Corporation and others.
 * All rights reserved. This program and the accompanying materials
 * are made available under the terms of the Eclipse Public License 2.0
 * which accompanies this distribution, and is available at
 * http://www.eclipse.org/legal/epl-2.0/
 * 
 * SPDX-License-Identifier: EPL-2.0
 *******************************************************************************/
```

### Scenario 2: File Last Updated This Year
**Action:** No change needed (already has 2026)

```
Current: Copyright (c) 2015, 2026 IBM Corporation
Action: No change needed
```

### Scenario 3: File Last Updated Previous Year
**Action:** Update end year to 2026

```
Before: Copyright (c) 2015, 2024 IBM Corporation
After:  Copyright (c) 2015, 2026 IBM Corporation
```

### Scenario 4: File Never Modified Since Creation
**Action:** Update to range

```
Before: Copyright (c) 2015 IBM Corporation
After:  Copyright (c) 2015, 2026 IBM Corporation
```

## Update Pattern

**Open Liberty has two copyright formats:**

### Format 1 - With "(c)"

**Pattern to Find:**
```
Copyright (c) YYYY, ZZZZ IBM Corporation
```

**Pattern to Replace With:**
```
Copyright (c) YYYY, $CURRENT_YEAR IBM Corporation
```

### Format 2 - Without "(c)", with "and others"

**Pattern to Find:**
```
Copyright YYYY, ZZZZ IBM Corporation and others.
```

**Pattern to Replace With:**
```
Copyright YYYY, $CURRENT_YEAR IBM Corporation and others.
```

Where:
- `YYYY` = Original year (e.g., 2015) - **NEVER CHANGE THIS**
- `ZZZZ` = Last update year (e.g., 2024) - **UPDATE THIS TO CURRENT YEAR**
- `$CURRENT_YEAR` = Obtained dynamically via `date +%Y`

**Rule:** Keep original year, update end year to current year (obtained dynamically).

## Automated Update Script

### Complete Update Script
```bash
#!/bin/bash
# update-copyrights.sh

# Get current year dynamically
CURRENT_YEAR=$(date +%Y)

echo "Updating copyright years in modified files to $CURRENT_YEAR..."

# Get all modified files
MODIFIED_FILES=$(git diff --name-only HEAD)

# Counter
UPDATED=0

for file in $MODIFIED_FILES; do
  # Check if file exists and has IBM copyright
  if [ -f "$file" ] && grep -q "Copyright.*IBM Corporation" "$file"; then
    # Update copyright year - handle both formats
    if [[ "$OSTYPE" == "darwin"* ]]; then
      # macOS
      # Format 1: Copyright (c) YYYY, ZZZZ IBM Corporation
      sed -i '' "s/Copyright (c) \([0-9]*\), [0-9]* IBM Corporation/Copyright (c) \1, $CURRENT_YEAR IBM Corporation/" "$file"
      # Format 2: Copyright YYYY, ZZZZ IBM Corporation and others.
      sed -i '' "s/Copyright \([0-9]*\), [0-9]* IBM Corporation and others\./Copyright \1, $CURRENT_YEAR IBM Corporation and others./" "$file"
    else
      # Linux
      # Format 1: Copyright (c) YYYY, ZZZZ IBM Corporation
      sed -i "s/Copyright (c) \([0-9]*\), [0-9]* IBM Corporation/Copyright (c) \1, $CURRENT_YEAR IBM Corporation/" "$file"
      # Format 2: Copyright YYYY, ZZZZ IBM Corporation and others.
      sed -i "s/Copyright \([0-9]*\), [0-9]* IBM Corporation and others\./Copyright \1, $CURRENT_YEAR IBM Corporation and others./" "$file"
    fi
    echo "Updated: $file"
    ((UPDATED++))
  fi
done

echo ""
echo "Updated $UPDATED files to year $CURRENT_YEAR"
echo ""
echo "IMPORTANT: Please verify the changes:"
echo "1. Run: git diff | grep -A 5 'Copyright'"
echo "2. Check against Open Liberty guidelines:"
echo "   https://github.com/OpenLiberty/open-liberty/blob/release/CONTRIBUTING.md"
echo "3. Verify no 'IBM Confidential' text appears"
echo "4. Confirm SPDX-License-Identifier: EPL-2.0 is present"
```

### Usage
```bash
chmod +x update-copyrights.sh
./update-copyrights.sh
```

## Important Notes

1. **Dynamic Year**: Script obtains current year dynamically using `date +%Y`
2. **Only Modified Files**: Script only processes files in `git diff --name-only HEAD`
3. **Preserve Original Year**: The sed pattern preserves the first year using `\1`
4. **Both Formats**: Script handles both Open Liberty copyright formats
5. **IBM Headers Only**: Script only updates IBM copyright headers, preserves non-IBM headers
6. **Platform Detection**: Script detects macOS vs Linux for correct sed syntax
7. **Manual Verification Required**: Always review changes against Open Liberty guidelines
8. **No Confidential**: Ensure no "IBM Confidential" text in Open Liberty files
9. **SPDX Required**: Verify `SPDX-License-Identifier: EPL-2.0` is present in headers