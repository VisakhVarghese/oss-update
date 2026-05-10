---
name: compilation-error-resolver
description: Resolve common compilation errors during OSS dependency updates in Open Liberty. Use this skill whenever you encounter build failures, compilation errors, missing imports, version conflicts, or dependency issues when updating OSS libraries like Apache CXF, RESTEasy, JAXB, Jackson, or Jersey. This skill provides quick solutions for Import-Package errors, Export-Package issues, buildpath problems, bnd.overrides precedence, API changes, and version conflicts. Always use this when compilation fails during OSS updates, when you see "cannot find symbol" errors, package conflicts, or dependency resolution failures.
---

# Compilation Error Resolution Skill

## Purpose

Quick reference for diagnosing and resolving common compilation errors during OSS dependency updates in Open Liberty bundles.

## Inputs

### Required Inputs
- **Bundle Name**: Name of the bundle failing to compile
  - Example: `com.ibm.ws.org.apache.cxf.cxf.core.3.2`
- **Error Output**: Compilation error messages from Gradle
  - Source: `./gradlew {bundle-name}:build` output
- **JAVA_21_HOME**: Path to Java 21 JDK
  - Example: `/Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home`

### Optional Inputs
- **Previous Fix Attempts**: List of fixes already tried
  - Default: None (first attempt)

## Outputs

**Artifact Location:** No artifacts generated (direct file modifications)

**Modified Files:**
- `dev/{bundle-name}/bnd.bnd` - Updated Import-Package, Export-Package, or buildpath
- `dev/{bundle-name}/bnd.overrides` - Updated version properties (if file exists)
- `dev/{bundle-name}/src/**/*.java` - Updated source code for API changes

**Verification:**
- Successful compilation: `./gradlew {bundle-name}:build` exits with code 0
- No compilation errors in output

## Steps

```
<Steps>
<Step>
Run Initial Compilation:
- Set JAVA_21_HOME environment variable
- Execute compilation:
    ```bash
    export JAVA_21_HOME=/path/to/java21
    ./gradlew {bundle-name}:build
    ```
- Capture full error output
- Identify error type from error messages
</Step>

<Step>
Analyze Error Type:
Read error messages and classify:

**Missing Import Errors:**
- `error: package org.apache.cxf.transport does not exist`
- `error: cannot find symbol: class TransportFactory`

**Version Conflict Errors:**
- `error: package org.apache.cxf.core has been split across multiple bundles`
- `error: version conflict for org.apache.cxf.common`

**Dependency Errors:**
- `error: cannot resolve: com.ibm.ws.org.apache.cxf.cxf.core.3.2`
- `error: missing requirement: buildpath dependency not found`

**Export-Package Errors:**
- `error: package org.apache.cxf.internal is not exported`
- `error: split package detected`

**API Change Errors:**
- `error: method doSomething(String) not found`
- `error: incompatible types: String cannot be converted to Optional<String>`

**bnd.overrides Precedence Issues:**
- Updated bnd.bnd but compilation still uses old version
</Step>

<Step>
Apply Error-Specific Fix:

**For Missing Import Errors:**
Add missing package to Import-Package in bnd.bnd:
    ```properties
    Import-Package: \
      org.apache.cxf.transport.*;version="[3.5,4)", \
      *
    ```
Version range guidelines:
- `[3.5,4)` for major version compatibility
- `[3.5.5,3.6)` for minor version range
- `*` as last entry to import everything else

**For Version Conflict Errors:**
Update version ranges in Import-Package to be more flexible:
    ```properties
    # Before
    Import-Package: \
      org.apache.cxf.core.*;version="[3.5.5,3.5.6)", \
    
    # After
    Import-Package: \
      org.apache.cxf.core.*;version="[3.5,4)", \
    ```

**For Dependency Errors:**
Use correct Liberty bundle format in buildpath (NOT Maven coordinates):
    ```properties
    # Correct (Liberty bundle reference)
    -buildpath: \
      com.ibm.ws.org.apache.cxf.cxf.core.3.2;version=latest, \
      com.ibm.ws.logging;version=latest
    
    # WRONG (Maven coordinates - don't use)
    -buildpath: \
      org.apache.cxf:cxf-core:3.5.9
    ```

**For Export-Package Errors:**
Add missing exports or exclude internal packages:
    ```properties
    Export-Package: \
      org.apache.cxf.core;version=3.5.9, \
      org.apache.cxf.transport.*;version=3.5.9, \
      !org.apache.cxf.internal.*
    ```
Note: Use `!` prefix to exclude packages

**For bnd.overrides Precedence Issues:**
Check for bnd.overrides file and update it:
    ```bash
    ls -la bnd.overrides
    ```
If exists, update version there (bnd.overrides takes precedence):
    ```properties
    cxfVersion=3.5.9
    ```

**For API Change Errors:**
Update code to match new API:
    ```java
    // Old API (3.5.5)
    String value = obj.doSomething("param");
    
    // New API (3.5.9)
    Optional<String> value = obj.doSomething("param");
    String result = value.orElse("default");
    ```
</Step>

<Step>
Retry Compilation:
- Clean build artifacts:
    ```bash
    ./gradlew {bundle-name}:clean
    ```
- Retry compilation:
    ```bash
    ./gradlew {bundle-name}:build
    ```
- Check if errors resolved
- If new errors appear, return to Step 2
- If same errors persist, try alternative fix
</Step>

<Step>
Verify Success:
- Confirm build exits with code 0
- Check for "BUILD SUCCESSFUL" message
- Verify no compilation warnings (if possible)
- Document fixes applied for future reference
</Step>

<Step>
Escalate if Needed:
If after 3-4 fix attempts compilation still fails:
1. Document all errors encountered
2. List all fixes attempted
3. Check if upstream API changed significantly
4. Consider if bundle needs major refactoring
5. Report to user for guidance
</Step>
</Steps>
```

## Notes

### Quick Reference: bnd.bnd Structure

```properties
# Bundle metadata
Bundle-Name: Apache CXF Core
Bundle-SymbolicName: com.ibm.ws.org.apache.cxf.cxf.core.3.2
Bundle-Version: 1.0.0

# Version properties
cxfVersion=3.5.9

# Dependencies
-buildpath: \
  com.ibm.ws.logging;version=latest, \
  com.ibm.ws.kernel.service;version=latest

# Imports
Import-Package: \
  org.apache.cxf.*;version="[3.5,4)", \
  javax.xml.ws.*;version="[2.2,3)", \
  *

# Exports
Export-Package: \
  org.apache.cxf.core;version=${cxfVersion}, \
  org.apache.cxf.transport.*;version=${cxfVersion}
```

### Debugging Commands

**Check Effective Configuration:**
```bash
# See what bnd actually uses
./gradlew {bundle-name}:bnd
```

**Verify Dependencies:**
```bash
# List bundle dependencies
./gradlew {bundle-name}:dependencies
```

**Clean Build:**
```bash
# Remove cached artifacts
./gradlew {bundle-name}:clean
rm -rf build/
```

### Common Mistakes to Check

- Wrong version property name
- Missing semicolon in buildpath
- Incorrect package name in Import-Package
- Using Maven coordinates instead of Liberty bundle names
- Forgetting to update bnd.overrides when it exists
- Version ranges too restrictive

### Version Range Patterns

- `[3.5,4)` - Include 3.5.x, exclude 4.0 (major version compatibility)
- `[3.5.5,3.5.9]` - Specific range (exact versions)
- `[3.5,3.6)` - Minor version range
- `*` - Import everything else (always last entry)

### Export-Package vs Import-Package

**Export-Package** uses exact versions:
```properties
Export-Package: \
  org.apache.cxf.core;version=3.5.9
```

**Import-Package** uses version ranges:
```properties
Import-Package: \
  org.apache.cxf.core.*;version="[3.5,4)"