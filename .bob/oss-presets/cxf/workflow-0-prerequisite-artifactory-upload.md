# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update - Prerequisite Workflow
## Artifactory Upload: All {{LIBRARY_NAME}} Dependencies

### Overview

This prerequisite workflow must be completed **BEFORE** any of the four developer workflows begin. One team member will be responsible for uploading all {{LIBRARY_NAME}} {{NEW_VERSION}} artifacts to IBM's internal Artifactory using the web-based uploader tool.

**Uploader Tool URL:** https://libh-proxy1.fyre.ibm.com/uploader/

**Estimated Time:** 2-3 hours

---

## Prerequisites

- Access to IBM internal network
- Access to the Artifactory uploader tool at https://libh-proxy1.fyre.ibm.com/uploader/
- Web browser (Chrome or Firefox recommended)

---

## {{LIBRARY_NAME}} License Information

All {{LIBRARY_NAME}} artifacts use the following license information:

- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location (Base):** https://repo1.maven.org/maven2/org/apache/cxf/

---

## Artifacts to Upload

### Core {{LIBRARY_NAME}} Bundles (Version {{NEW_VERSION}})

#### 1. cxf-core
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-core/{{NEW_VERSION}}/cxf-core-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-core/{{NEW_VERSION}}/cxf-core-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-core/{{NEW_VERSION}}/

#### 2. cxf-rt-frontend-jaxws
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxws/{{NEW_VERSION}}/cxf-rt-frontend-jaxws-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxws/{{NEW_VERSION}}/cxf-rt-frontend-jaxws-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxws/{{NEW_VERSION}}/

#### 3. cxf-rt-frontend-simple
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-simple/{{NEW_VERSION}}/cxf-rt-frontend-simple-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-simple/{{NEW_VERSION}}/cxf-rt-frontend-simple-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-simple/{{NEW_VERSION}}/

#### 4. cxf-rt-bindings-soap
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-soap/{{NEW_VERSION}}/cxf-rt-bindings-soap-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-soap/{{NEW_VERSION}}/cxf-rt-bindings-soap-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-soap/{{NEW_VERSION}}/

#### 5. cxf-rt-bindings-xml
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-xml/{{NEW_VERSION}}/cxf-rt-bindings-xml-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-xml/{{NEW_VERSION}}/cxf-rt-bindings-xml-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-xml/{{NEW_VERSION}}/

#### 6. cxf-rt-databinding-jaxb
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-databinding-jaxb/{{NEW_VERSION}}/cxf-rt-databinding-jaxb-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-databinding-jaxb/{{NEW_VERSION}}/cxf-rt-databinding-jaxb-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-databinding-jaxb/{{NEW_VERSION}}/

#### 7. cxf-rt-transports-http
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http/{{NEW_VERSION}}/cxf-rt-transports-http-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http/{{NEW_VERSION}}/cxf-rt-transports-http-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http/{{NEW_VERSION}}/

#### 8. cxf-rt-transports-http-hc
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http-hc/{{NEW_VERSION}}/cxf-rt-transports-http-hc-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http-hc/{{NEW_VERSION}}/cxf-rt-transports-http-hc-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http-hc/{{NEW_VERSION}}/

#### 9. cxf-rt-wsdl
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-wsdl/{{NEW_VERSION}}/cxf-rt-wsdl-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-wsdl/{{NEW_VERSION}}/cxf-rt-wsdl-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-wsdl/{{NEW_VERSION}}/

#### 10. cxf-tools-common
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-common/{{NEW_VERSION}}/cxf-tools-common-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-common/{{NEW_VERSION}}/cxf-tools-common-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-common/{{NEW_VERSION}}/

#### 11. cxf-tools-wsdlto-core
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-core/{{NEW_VERSION}}/cxf-tools-wsdlto-core-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-core/{{NEW_VERSION}}/cxf-tools-wsdlto-core-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-core/{{NEW_VERSION}}/

#### 12. cxf-tools-wsdlto-frontend-jaxws
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-frontend-jaxws/{{NEW_VERSION}}/cxf-tools-wsdlto-frontend-jaxws-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-frontend-jaxws/{{NEW_VERSION}}/cxf-tools-wsdlto-frontend-jaxws-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-frontend-jaxws/{{NEW_VERSION}}/

### Policy & Management Bundles (Version {{NEW_VERSION}})

#### 13. cxf-rt-ws-addr
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-addr/{{NEW_VERSION}}/cxf-rt-ws-addr-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-addr/{{NEW_VERSION}}/cxf-rt-ws-addr-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-addr/{{NEW_VERSION}}/

#### 14. cxf-rt-ws-policy
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-policy/{{NEW_VERSION}}/cxf-rt-ws-policy-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-policy/{{NEW_VERSION}}/cxf-rt-ws-policy-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-policy/{{NEW_VERSION}}/

#### 15. cxf-rt-ws-mex
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-mex/{{NEW_VERSION}}/cxf-rt-ws-mex-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-mex/{{NEW_VERSION}}/cxf-rt-ws-mex-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-mex/{{NEW_VERSION}}/

#### 16. cxf-rt-management
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-management/{{NEW_VERSION}}/cxf-rt-management-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-management/{{NEW_VERSION}}/cxf-rt-management-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-management/{{NEW_VERSION}}/

### Security Bundles (Version {{NEW_VERSION}}.1)

**Note:** Security bundles use version {{NEW_VERSION}}.1 (not {{NEW_VERSION}})

#### 17. cxf-rt-security
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security/{{NEW_VERSION}}.1/cxf-rt-security-{{NEW_VERSION}}.1.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security/{{NEW_VERSION}}.1/cxf-rt-security-{{NEW_VERSION}}.1.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security/{{NEW_VERSION}}.1/

#### 18. cxf-rt-security-saml
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security-saml/{{NEW_VERSION}}.1/cxf-rt-security-saml-{{NEW_VERSION}}.1.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security-saml/{{NEW_VERSION}}.1/cxf-rt-security-saml-{{NEW_VERSION}}.1.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security-saml/{{NEW_VERSION}}.1/

#### 19. cxf-rt-ws-security
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-security/{{NEW_VERSION}}.1/cxf-rt-ws-security-{{NEW_VERSION}}.1.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-security/{{NEW_VERSION}}.1/cxf-rt-ws-security-{{NEW_VERSION}}.1.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-security/{{NEW_VERSION}}.1/

### JAX-RS Bundles (Version {{NEW_VERSION}})

#### 20. cxf-rt-frontend-jaxrs
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxrs/{{NEW_VERSION}}/cxf-rt-frontend-jaxrs-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxrs/{{NEW_VERSION}}/cxf-rt-frontend-jaxrs-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxrs/{{NEW_VERSION}}/

#### 21. cxf-rt-rs-client
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-client/{{NEW_VERSION}}/cxf-rt-rs-client-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-client/{{NEW_VERSION}}/cxf-rt-rs-client-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-client/{{NEW_VERSION}}/

#### 22. cxf-rt-rs-sse
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-sse/{{NEW_VERSION}}/cxf-rt-rs-sse-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-sse/{{NEW_VERSION}}/cxf-rt-rs-sse-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-sse/{{NEW_VERSION}}/

#### 23. cxf-rt-rs-json-basic
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-json-basic/{{NEW_VERSION}}/cxf-rt-rs-json-basic-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-json-basic/{{NEW_VERSION}}/cxf-rt-rs-json-basic-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-json-basic/{{NEW_VERSION}}/

### MicroProfile REST Client Bundles (Version {{NEW_VERSION}})

#### 24. cxf-rt-rs-mp-client
- **Download URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-mp-client/{{NEW_VERSION}}/cxf-rt-rs-mp-client-{{NEW_VERSION}}.jar
- **POM URL:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-mp-client/{{NEW_VERSION}}/cxf-rt-rs-mp-client-{{NEW_VERSION}}.pom
- **License Type:** Apache License 2.0
- **Project URL:** https://cxf.apache.org/
- **Download Location:** https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-mp-client/{{NEW_VERSION}}/

---

## Upload Process

### Step 1: Download All Artifacts

Create a working directory and download all artifacts:

```bash
# Create working directory
mkdir -p ~/cxf-{{NEW_VERSION}}-upload
cd ~/cxf-{{NEW_VERSION}}-upload

# Download Core Bundles ({{NEW_VERSION}})
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-core/{{NEW_VERSION}}/cxf-core-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-core/{{NEW_VERSION}}/cxf-core-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxws/{{NEW_VERSION}}/cxf-rt-frontend-jaxws-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxws/{{NEW_VERSION}}/cxf-rt-frontend-jaxws-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-simple/{{NEW_VERSION}}/cxf-rt-frontend-simple-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-simple/{{NEW_VERSION}}/cxf-rt-frontend-simple-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-soap/{{NEW_VERSION}}/cxf-rt-bindings-soap-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-soap/{{NEW_VERSION}}/cxf-rt-bindings-soap-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-xml/{{NEW_VERSION}}/cxf-rt-bindings-xml-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-bindings-xml/{{NEW_VERSION}}/cxf-rt-bindings-xml-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-databinding-jaxb/{{NEW_VERSION}}/cxf-rt-databinding-jaxb-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-databinding-jaxb/{{NEW_VERSION}}/cxf-rt-databinding-jaxb-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http/{{NEW_VERSION}}/cxf-rt-transports-http-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http/{{NEW_VERSION}}/cxf-rt-transports-http-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http-hc/{{NEW_VERSION}}/cxf-rt-transports-http-hc-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-transports-http-hc/{{NEW_VERSION}}/cxf-rt-transports-http-hc-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-wsdl/{{NEW_VERSION}}/cxf-rt-wsdl-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-wsdl/{{NEW_VERSION}}/cxf-rt-wsdl-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-common/{{NEW_VERSION}}/cxf-tools-common-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-common/{{NEW_VERSION}}/cxf-tools-common-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-core/{{NEW_VERSION}}/cxf-tools-wsdlto-core-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-core/{{NEW_VERSION}}/cxf-tools-wsdlto-core-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-frontend-jaxws/{{NEW_VERSION}}/cxf-tools-wsdlto-frontend-jaxws-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-tools-wsdlto-frontend-jaxws/{{NEW_VERSION}}/cxf-tools-wsdlto-frontend-jaxws-{{NEW_VERSION}}.pom

# Download Policy & Management Bundles ({{NEW_VERSION}})
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-addr/{{NEW_VERSION}}/cxf-rt-ws-addr-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-addr/{{NEW_VERSION}}/cxf-rt-ws-addr-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-policy/{{NEW_VERSION}}/cxf-rt-ws-policy-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-policy/{{NEW_VERSION}}/cxf-rt-ws-policy-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-mex/{{NEW_VERSION}}/cxf-rt-ws-mex-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-mex/{{NEW_VERSION}}/cxf-rt-ws-mex-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-management/{{NEW_VERSION}}/cxf-rt-management-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-management/{{NEW_VERSION}}/cxf-rt-management-{{NEW_VERSION}}.pom

# Download Security Bundles ({{NEW_VERSION}}.1)
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security/{{NEW_VERSION}}.1/cxf-rt-security-{{NEW_VERSION}}.1.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security/{{NEW_VERSION}}.1/cxf-rt-security-{{NEW_VERSION}}.1.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security-saml/{{NEW_VERSION}}.1/cxf-rt-security-saml-{{NEW_VERSION}}.1.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-security-saml/{{NEW_VERSION}}.1/cxf-rt-security-saml-{{NEW_VERSION}}.1.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-security/{{NEW_VERSION}}.1/cxf-rt-ws-security-{{NEW_VERSION}}.1.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-ws-security/{{NEW_VERSION}}.1/cxf-rt-ws-security-{{NEW_VERSION}}.1.pom

# Download JAX-RS Bundles ({{NEW_VERSION}})
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxrs/{{NEW_VERSION}}/cxf-rt-frontend-jaxrs-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-frontend-jaxrs/{{NEW_VERSION}}/cxf-rt-frontend-jaxrs-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-client/{{NEW_VERSION}}/cxf-rt-rs-client-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-client/{{NEW_VERSION}}/cxf-rt-rs-client-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-sse/{{NEW_VERSION}}/cxf-rt-rs-sse-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-sse/{{NEW_VERSION}}/cxf-rt-rs-sse-{{NEW_VERSION}}.pom
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-json-basic/{{NEW_VERSION}}/cxf-rt-rs-json-basic-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-json-basic/{{NEW_VERSION}}/cxf-rt-rs-json-basic-{{NEW_VERSION}}.pom

# Download MicroProfile REST Client Bundles ({{NEW_VERSION}})
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-mp-client/{{NEW_VERSION}}/cxf-rt-rs-mp-client-{{NEW_VERSION}}.jar
wget https://repo1.maven.org/maven2/org/apache/cxf/cxf-rt-rs-mp-client/{{NEW_VERSION}}/cxf-rt-rs-mp-client-{{NEW_VERSION}}.pom

# Verify downloads
ls -lh *.jar | wc -l  # Should show 24 jar files
ls -lh *.pom | wc -l  # Should show 24 pom files
```

### Step 2: Upload Each Artifact via Web Form

For each artifact, follow this process:

1. **Open the uploader tool:** https://libh-proxy1.fyre.ibm.com/uploader/

2. **Upload the JAR file** - The form will auto-populate from the POM file

3. **Fill in the three required fields:**
   - **Choose license type(s):** Apache License 2.0
   - **Project URL:** https://cxf.apache.org/
   - **Download location:** [Use the specific download location URL for each artifact from the list above]

4. **Submit the form**

5. **Verify upload success** - Check for confirmation message

6. **Repeat for all 24 artifacts**

### Step 3: Upload Checklist

Track your progress as you upload each artifact:

**Core Bundles ({{NEW_VERSION}}):**
- [ ] cxf-core-{{NEW_VERSION}}.jar
- [ ] cxf-rt-frontend-jaxws-{{NEW_VERSION}}.jar
- [ ] cxf-rt-frontend-simple-{{NEW_VERSION}}.jar
- [ ] cxf-rt-bindings-soap-{{NEW_VERSION}}.jar
- [ ] cxf-rt-bindings-xml-{{NEW_VERSION}}.jar
- [ ] cxf-rt-databinding-jaxb-{{NEW_VERSION}}.jar
- [ ] cxf-rt-transports-http-{{NEW_VERSION}}.jar
- [ ] cxf-rt-transports-http-hc-{{NEW_VERSION}}.jar
- [ ] cxf-rt-wsdl-{{NEW_VERSION}}.jar
- [ ] cxf-tools-common-{{NEW_VERSION}}.jar
- [ ] cxf-tools-wsdlto-core-{{NEW_VERSION}}.jar
- [ ] cxf-tools-wsdlto-frontend-jaxws-{{NEW_VERSION}}.jar

**Policy & Management Bundles ({{NEW_VERSION}}):**
- [ ] cxf-rt-ws-addr-{{NEW_VERSION}}.jar
- [ ] cxf-rt-ws-policy-{{NEW_VERSION}}.jar
- [ ] cxf-rt-ws-mex-{{NEW_VERSION}}.jar
- [ ] cxf-rt-management-{{NEW_VERSION}}.jar

**Security Bundles ({{NEW_VERSION}}.1):**
- [ ] cxf-rt-security-{{NEW_VERSION}}.1.jar
- [ ] cxf-rt-security-saml-{{NEW_VERSION}}.1.jar
- [ ] cxf-rt-ws-security-{{NEW_VERSION}}.1.jar

**JAX-RS Bundles ({{NEW_VERSION}}):**
- [ ] cxf-rt-frontend-jaxrs-{{NEW_VERSION}}.jar
- [ ] cxf-rt-rs-client-{{NEW_VERSION}}.jar
- [ ] cxf-rt-rs-sse-{{NEW_VERSION}}.jar
- [ ] cxf-rt-rs-json-basic-{{NEW_VERSION}}.jar

**MicroProfile REST Client Bundles ({{NEW_VERSION}}):**
- [ ] cxf-rt-rs-mp-client-{{NEW_VERSION}}.jar

### Step 4: Verify All Uploads

After uploading all artifacts, verify they are accessible in Artifactory.

### Step 5: Notify Team

Once all uploads are complete, notify the four developers that they can begin their workflows:

**Email Template:**

```
Subject: {{LIBRARY_NAME}} {{NEW_VERSION}} Artifacts Available in Artifactory

Team,

All {{LIBRARY_NAME}} {{NEW_VERSION}} and {{NEW_VERSION}}.1 artifacts have been uploaded to IBM Artifactory and are ready for use.

Uploaded artifacts:
- 12 Core {{LIBRARY_NAME}} bundles (version {{NEW_VERSION}})
- 4 Policy & Management bundles (version {{NEW_VERSION}})
- 3 Security bundles (version {{NEW_VERSION}}.1)
- 4 JAX-RS bundles (version {{NEW_VERSION}})
- 1 MicroProfile REST Client bundle (version {{NEW_VERSION}})

Total: 24 artifacts

You can now proceed with your assigned workflows:
- Developer 1: JAX-WS Core & Transport (workflow-1-jaxws-core-transport.md)
- Developer 2: JAX-WS Security & Policy (workflow-2-jaxws-security-policy.md)
- Developer 3: JAX-RS Core & Client (workflow-3-jaxrs-core-client.md)
- Developer 4: JAX-RS MicroProfile REST Client (workflow-4-jaxrs-mp-restclient.md)

All artifacts are available in Artifactory.

Please proceed with Step 3 (Update Jars in Liberty) in your respective workflows.
```

---

## Troubleshooting

### Upload Form Issues

**Problem:** Form doesn't auto-populate from POM
- **Solution:** Manually enter artifact information from the POM file

**Problem:** Upload fails with error
- **Solution:** Check network connectivity, verify file integrity, try again

**Problem:** License field not accepting "Apache License 2.0"
- **Solution:** Try "Apache-2.0" or select from dropdown if available

### Download Issues

**Problem:** wget fails to download artifact
- **Solution:** Check URL, verify Maven Central is accessible, try curl instead

**Problem:** Downloaded file is corrupted
- **Solution:** Re-download, verify checksum against Maven Central

---

## Success Criteria

✅ All 24 {{LIBRARY_NAME}} artifacts downloaded successfully
✅ All 24 artifacts uploaded to IBM Artifactory via web form
✅ All uploads verified and accessible
✅ Team notified that artifacts are ready
✅ Developers can proceed with their workflows

---

## Timeline

- **Download artifacts:** 30 minutes
- **Upload 24 artifacts via web form:** 1.5-2 hours (5 minutes per artifact)
- **Verification:** 15 minutes
- **Total:** 2-3 hours