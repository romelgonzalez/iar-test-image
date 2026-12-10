# Test image for runtime image assessment (IAR). Harmless content, known-vulnerable versions.
FROM debian:12-slim

# Application package outside the OS package manager (Log4Shell, CVE-2021-44228)
ADD https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-core/2.14.1/log4j-core-2.14.1.jar /opt/app/lib/log4j-core-2.14.1.jar

# Static ELF binary outside the OS package manager (old Go toolchain / old kubectl)
ADD https://dl.k8s.io/release/v1.20.0/bin/linux/amd64/kubectl /opt/app/bin/kubectl
RUN chmod +x /opt/app/bin/kubectl

# EICAR antivirus test file (harmless industry-standard test string)
RUN printf '%s' 'X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*' > /opt/app/eicar.com

CMD ["sleep", "86400"]
