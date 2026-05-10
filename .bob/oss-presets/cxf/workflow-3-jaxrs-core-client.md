# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## Developer 3: JAX-RS Core & Client

### Prerequisites

**IMPORTANT:** Before starting this workflow, ensure that the prerequisite Artifactory upload workflow has been completed. See [`workflow-0-prerequisite-artifactory-upload.md`](workflow-0-prerequisite-artifactory-upload.md) for details.

All {{LIBRARY_NAME}} {{NEW_VERSION}} artifacts must be available in IBM Artifactory before proceeding.

---

### Your Assignment

You are responsible for updating the core JAX-RS and client {{LIBRARY_NAME}} bundles from version {{OLD_VERSION}} to {{NEW_VERSION}}.

**{{LIBRARY_NAME}} Bundles (6):**
- `com.ibm.ws.org.apache.cxf.cxf.rt.rs.client.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.rs.service.description.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.rs.sse.3.2`
- `com.ibm.ws.jaxrs.2.0.client` (uses {{LIBRARY_NAME}} 3.1.18 - separate track if needed)
- `com.ibm.ws.jaxrs.2.0.server` (uses {{LIBRARY_NAME}} 3.1.18 - separate track if needed)

**Liberty Implementation Bundles (5):**
- `com.ibm.ws.jaxrs.2.1.common`
- `com.ibm.ws.jaxrs.2.1.server`
- `com.ibm.ws.jaxrs.2.1.client`
- `com.ibm.ws.jaxrs.2.0.beanvalidation`
- `com.ibm.ws.jaxrs.2.0.concurrent`

**FAT Tests (3):**
- `com.ibm.ws.jaxrs.2.1_fat`
- `com.ibm.ws.jaxrs.2.1.client_fat`
- `io.openliberty.jaxrs.global.handler.internal_fat`

---

## Step 1: Identify Target OSS Version

**Objective:** Review {{LIBRARY_NAME}} {{NEW_VERSION}} release notes focusing on JAX-RS changes.

### Actions:

```bash
# Review JAX-RS specific changes
curl -s https://cxf.apache.org/docs/35-migration-guide.html | grep -A 30 "jaxrs\|rest"

# Check SSE (Server-Sent Events) changes
grep -i "sse\|server-sent" apache-cxf-{{NEW_VERSION}}/CHANGES.txt

# Review JAX-RS client changes
grep -i "client\|jaxrs.*client" apache-cxf-{{NEW_VERSION}}/CHANGES.txt

# Check provider and filter changes
grep -i "provider\|filter\|interceptor" apache-cxf-{{NEW_VERSION}}/rt/frontend/jaxrs/CHANGES.txt
```

### Deliverable:
Create document: `docs/cxf-{{NEW_VERSION}}-jaxrs-analysis.md` containing:
- Summary of JAX-RS changes in {{LIBRARY_NAME}} {{NEW_VERSION}}
- Client API updates
- Provider/filter changes
- SSE improvements
- Breaking changes affecting JAX-RS
- Impact assessment on Liberty JAX-RS features

---

## Step 2: Update Jars in Liberty

**Objective:** Update version properties in Liberty JAX-RS bundle files.

### Actions:

```bash
# Navigate to Liberty dev directory
cd dev

# Update JAX-RS {{LIBRARY_NAME}} bundles ({{OLD_VERSION}} → {{NEW_VERSION}})
for bundle in com.ibm.ws.org.apache.cxf.cxf.rt.rs.client.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.rs.service.description.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.rs.sse.3.2; do
  sed -i '' 's/cxfVersion={{OLD_VERSION}}/cxfVersion={{NEW_VERSION}}/' $bundle/bnd.bnd
  echo "Updated $bundle to {{NEW_VERSION}}"
done

# Note: jaxrs.2.0.client and jaxrs.2.0.server use {{LIBRARY_NAME}} 3.1.18
# These may need separate update if required
```

### Deliverable:
- 4 JAX-RS {{LIBRARY_NAME}} bundles updated to cxfVersion={{NEW_VERSION}}
- Verify changes with `git diff`

---

## Step 3: Identify Changes in Overlay Files

**Objective:** Compare {{LIBRARY_NAME}} {{OLD_VERSION}} vs {{NEW_VERSION}} focusing on JAX-RS overlay files.

### Actions:

```bash
# Download {{LIBRARY_NAME}} source archives
wget https://archive.apache.org/dist/cxf/{{OLD_VERSION}}/apache-cxf-{{OLD_VERSION}}-src.zip
wget https://archive.apache.org/dist/cxf/{{NEW_VERSION}}/apache-cxf-{{NEW_VERSION}}-src.zip

# Extract sources
unzip apache-cxf-{{OLD_VERSION}}-src.zip
unzip apache-cxf-{{NEW_VERSION}}-src.zip

# Identify JAX-RS overlay files
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2/src/ > jaxrs-overlays.txt
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.rs.client.3.2/src/ >> jaxrs-overlays.txt

# Compare JAX-RS provider changes
diff -r apache-cxf-{{OLD_VERSION}}/rt/frontend/jaxrs/src/main/java/org/apache/cxf/jaxrs/provider/ \
        apache-cxf-{{NEW_VERSION}}/rt/frontend/jaxrs/src/main/java/org/apache/cxf/jaxrs/provider/

# Compare JAX-RS client changes
diff -r apache-cxf-{{OLD_VERSION}}/rt/rs/client/src/main/java/org/apache/cxf/jaxrs/client/ \
        apache-cxf-{{NEW_VERSION}}/rt/rs/client/src/main/java/org/apache/cxf/jaxrs/client/

# Compare SSE changes
diff -r apache-cxf-{{OLD_VERSION}}/rt/rs/sse/src/main/java/org/apache/cxf/jaxrs/sse/ \
        apache-cxf-{{NEW_VERSION}}/rt/rs/sse/src/main/java/org/apache/cxf/jaxrs/sse/
```

### Key JAX-RS Overlay Files to Check:
- `com/ibm/ws/jaxrs20/cache/` - Liberty caching mechanism
- `org/apache/cxf/jaxrs/impl/ResponseImpl.java` - Liberty response handling
- `org/apache/cxf/jaxrs/impl/RequestImpl.java` - Liberty request handling
- `org/apache/cxf/jaxrs/provider/` - Liberty provider customizations
- `org/apache/cxf/jaxrs/client/spec/` - Liberty client spec implementation
- SSE event handling customizations

### Deliverable:
Create document: `docs/overlay-changes-jaxrs.md` containing:
- List of all JAX-RS overlay files
- Summary of provider/filter changes
- Client API modifications
- SSE updates
- Assessment of impact on Liberty JAX-RS integration

---

## Step 4: Pull Down New Version of Files

**Objective:** Copy new {{LIBRARY_NAME}} {{NEW_VERSION}} JAX-RS source files into Liberty bundles.

### Actions:

```bash
# Copy new JAX-RS frontend files
cp -r apache-cxf-{{NEW_VERSION}}/rt/frontend/jaxrs/src/main/java/org/apache/cxf/jaxrs/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2/src/org/apache/cxf/jaxrs/

# Copy new JAX-RS client files
cp -r apache-cxf-{{NEW_VERSION}}/rt/rs/client/src/main/java/org/apache/cxf/jaxrs/client/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.rs.client.3.2/src/org/apache/cxf/jaxrs/client/

# Copy new SSE files
cp -r apache-cxf-{{NEW_VERSION}}/rt/rs/sse/src/main/java/org/apache/cxf/jaxrs/sse/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.rs.sse.3.2/src/org/apache/cxf/jaxrs/sse/

# Copy new service description files
cp -r apache-cxf-{{NEW_VERSION}}/rt/rs/description/src/main/java/org/apache/cxf/jaxrs/model/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.rs.service.description.3.2/src/org/apache/cxf/jaxrs/model/
```

### Deliverable:
- New {{LIBRARY_NAME}} {{NEW_VERSION}} JAX-RS files copied into all 4 bundles
- Files ready for Liberty overlay merge

---

## Step 5: Merge Changes (Liberty Change)

**Objective:** Re-apply Liberty-specific JAX-RS modifications to new {{LIBRARY_NAME}} {{NEW_VERSION}} files.

### Actions:

For each JAX-RS overlay file:

```bash
# Use vimdiff or your preferred merge tool
vimdiff com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2/src/org/apache/cxf/jaxrs/impl/ResponseImpl.java \
        apache-cxf-{{NEW_VERSION}}/rt/frontend/jaxrs/src/main/java/org/apache/cxf/jaxrs/impl/ResponseImpl.java
```

### Critical JAX-RS Overlay Files:

1. **com/ibm/ws/jaxrs20/cache/**
   - Liberty caching mechanism for JAX-RS resources
   - Resource class caching
   - Provider caching

2. **org/apache/cxf/jaxrs/impl/ResponseImpl.java**
   - Liberty response handling
   - Custom header processing
   - Entity handling

3. **org/apache/cxf/jaxrs/impl/RequestImpl.java**
   - Liberty request processing
   - URI handling
   - Context injection

4. **org/apache/cxf/jaxrs/provider/**
   - Liberty provider customizations
   - JSON provider integration
   - XML provider customizations

5. **org/apache/cxf/jaxrs/client/spec/**
   - Liberty client implementation
   - Async client handling
   - Client configuration

6. **org/apache/cxf/jaxrs/sse/client/SseEventSourceImpl.java**
   - Liberty SSE client customizations
   - Thread context handling

### Liberty Change Marking Example:

```java
// Liberty Change - Integrate with Liberty caching
private static final Map<Class<?>, ResourceClass> resourceCache = 
    new ConcurrentHashMap<>();

@Override
public ResourceClass getResourceClass(Class<?> cls) {
    return resourceCache.computeIfAbsent(cls, c -> {
        // Liberty-specific resource class creation
        return createResourceClass(c);
    });
}
// End Liberty Change
```

### Deliverable:
- All JAX-RS overlay files merged with Liberty changes preserved
- All Liberty JAX-RS modifications marked with `// Liberty Change`
- Document any conflicts or issues in merge notes

---

## Step 6: Compile Locally

**Objective:** Build all updated JAX-RS bundles and verify compilation.

### Actions:

```bash
# Build JAX-RS {{LIBRARY_NAME}} bundles
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.rs.client.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.rs.service.description.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.rs.sse.3.2:build

# Build Liberty JAX-RS implementations
./gradlew com.ibm.ws.jaxrs.2.1.common:build
./gradlew com.ibm.ws.jaxrs.2.1.server:build
./gradlew com.ibm.ws.jaxrs.2.1.client:build
./gradlew com.ibm.ws.jaxrs.2.0.beanvalidation:build
./gradlew com.ibm.ws.jaxrs.2.0.concurrent:build
```

### Common JAX-RS Compilation Issues:
- Provider registration API changes
- Exception mapper signature changes
- Filter/interceptor API updates
- SSE event handling modifications
- Client API signature changes

### Deliverable:
- All 4 JAX-RS {{LIBRARY_NAME}} bundles compile successfully
- All 5 Liberty JAX-RS implementation bundles compile successfully
- No compilation errors or warnings

---

## Step 7: Run FAT Tests Locally

**Objective:** Execute JAX-RS functional acceptance tests.

### Actions:

```bash
# Run JAX-RS 2.1 FAT tests
./gradlew com.ibm.ws.jaxrs.2.1_fat:buildandrun

# Run JAX-RS 2.1 client FAT tests
./gradlew com.ibm.ws.jaxrs.2.1.client_fat:buildandrun

# Run JAX-RS global handler FAT tests
./gradlew io.openliberty.jaxrs.global.handler.internal_fat:buildandrun
```

### JAX-RS Test Coverage:
- Resource method invocation
- Provider registration and execution
- Exception mapping
- Filter and interceptor chains
- Client API functionality
- SSE event streaming
- Content negotiation
- Parameter injection
- Async processing
- Bean validation integration

### Deliverable:
- Test execution logs for all 3 JAX-RS test suites
- Initial test results (pass/fail counts)
- List of any failing JAX-RS tests

---

## Step 8: Iterate Through FAT Failures

**Objective:** Debug and fix JAX-RS test failures.

### Actions:

```bash
# Analyze JAX-RS test failures
grep "FAILED" build/com.ibm.ws.jaxrs.2.1_fat/output/*/results/*.xml

# View detailed test logs
less build/com.ibm.ws.jaxrs.2.1_fat/output/servers/*/logs/messages.log
less build/com.ibm.ws.jaxrs.2.1_fat/output/servers/*/logs/trace.log

# Re-run specific failing test
./gradlew com.ibm.ws.jaxrs.2.1_fat:buildandrun --tests "com.ibm.ws.jaxrs21.fat.specific.TestClass"
```

### Common JAX-RS Issues:

1. **Provider Registration Changes**
   - Check provider discovery mechanism
   - Verify provider priority handling
   - Review provider lifecycle

2. **Exception Mapper Modifications**
   - Verify exception hierarchy handling
   - Check exception mapper selection
   - Review error response generation

3. **SSE Event Handling Updates**
   - Check SSE event format
   - Verify event streaming
   - Review reconnection logic
   - Test event source lifecycle

4. **Client API Changes**
   - Verify client configuration
   - Check async client behavior
   - Review client filters/interceptors
   - Test client error handling

5. **Content Negotiation**
   - Check media type handling
   - Verify content type selection
   - Review charset handling

6. **Parameter Injection**
   - Verify @PathParam, @QueryParam handling
   - Check @HeaderParam, @CookieParam
   - Review @BeanParam processing
   - Test @Context injection

### JAX-RS Debugging Process:
1. Identify failing JAX-RS test
2. Review test logs and trace
3. Check for JAX-RS exceptions
4. Verify resource registration
5. Test provider chain execution
6. Fix code or overlay
7. Rebuild affected bundles
8. Re-run test
9. Verify fix doesn't break other tests
10. Document issue and resolution

### Deliverable:
- All 3 JAX-RS FAT test suites passing
- Document all JAX-RS issues found and fixes applied
- Update JAX-RS overlay documentation if needed

---

## Step 9: Local PR Review and Checklist

**Objective:** Self-review JAX-RS changes and prepare for pull request.

### Pre-PR Checklist:

- [ ] All 4 JAX-RS {{LIBRARY_NAME}} bundles updated to cxfVersion={{NEW_VERSION}}
- [ ] All 5 Liberty JAX-RS implementation bundles updated
- [ ] All Liberty JAX-RS overlays preserved and marked
- [ ] JAX-RS cache mechanism preserved
- [ ] Provider customizations preserved
- [ ] All bundles compile successfully with no errors
- [ ] All 3 JAX-RS FAT test suites passing (100% pass rate)
- [ ] SSE functionality tested
- [ ] Client API tested
- [ ] Provider/filter chains tested
- [ ] Exception mapping tested
- [ ] No new compiler warnings introduced
- [ ] Git commits follow AGENTS.md format
- [ ] Changes documented in commit messages
- [ ] Self-review completed (code quality, JAX-RS best practices)

### Git Commit Format:

```bash
git checkout -b cxf-{{NEW_VERSION}}-jaxrs-core

git add dev/com.ibm.ws.org.apache.cxf.cxf.rt.rs.*.3.2/
git add dev/com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxrs.3.2/
git add dev/com.ibm.ws.jaxrs.2.1.*/
git add dev/com.ibm.ws.jaxrs.2.0.beanvalidation/
git add dev/com.ibm.ws.jaxrs.2.0.concurrent/

git commit -m "Update {{LIBRARY_NAME}} to {{NEW_VERSION}} for JAX-RS core bundles

- Updated cxfVersion from {{OLD_VERSION}} to {{NEW_VERSION}} in 4 JAX-RS {{LIBRARY_NAME}} bundles
- Updated 5 Liberty JAX-RS 2.1 implementation bundles
- Preserved Liberty overlays in cache and provider handling
- All JAX-RS FAT tests passing (jaxrs.2.1_fat, client_fat, global.handler)

JAX-RS functionality verified:
- Resource invocation: PASS
- Provider registration: PASS
- Exception mapping: PASS
- SSE event streaming: PASS
- Client API: PASS
- Bean validation: PASS

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"

git push origin cxf-{{NEW_VERSION}}-jaxrs-core
```

### Create Pull Request:
1. Go to GitHub repository
2. Create PR from your branch to main
3. Fill in PR template
4. Request review from JAX-RS team member
5. Link to related issues if any

### Deliverable:
- Pull request created
- All JAX-RS checklist items verified
- Ready for team review

---

## Timeline Estimate

- **Step 1:** 0.5 days - Review JAX-RS release notes
- **Step 2:** 0.5 days - Upload to Artifactory
- **Step 3:** 0.5 days - Update bnd.bnd files
- **Step 4:** 1 day - Identify JAX-RS overlay changes
- **Step 5:** 0.5 days - Pull new JAX-RS files
- **Step 6:** 2 days - Merge Liberty JAX-RS changes
- **Step 7:** 1 day - Compile and fix errors
- **Step 8:** 1 day - Run JAX-RS FAT tests
- **Step 9:** 2-3 days - Fix JAX-RS test failures
- **Step 10:** 0.5 days - PR review and submission

**Total: 9-10 days**

---

## JAX-RS Best Practices

1. **Test with multiple content types** (JSON, XML, text)
2. **Verify async processing** works correctly
3. **Test SSE reconnection** scenarios
4. **Check client timeout** handling
5. **Verify provider priority** ordering
6. **Test exception mapper** hierarchy
7. **Check parameter injection** in all contexts
8. **Verify filter/interceptor** execution order

---

## Support and Questions

If you encounter JAX-RS issues:
1. Check with other JAX-RS team members
2. Review {{LIBRARY_NAME}} JAX-RS documentation
3. Check Liberty JAX-RS Slack channels
4. Review JAX-RS 2.1 specification
5. Escalate to team lead if blocked

---

## Success Criteria

✅ All 4 JAX-RS {{LIBRARY_NAME}} bundles updated to {{NEW_VERSION}}
✅ All 5 Liberty JAX-RS implementations updated
✅ All Liberty JAX-RS overlays preserved
✅ All bundles compile successfully
✅ All 3 JAX-RS FAT test suites passing
✅ SSE functionality verified
✅ Client API verified
✅ PR created and approved
✅ Changes merged to main branch