FROM node:26.13.1-trixie

# Set Locale
ENV LANG="C.UTF-8"
ENV LC_ALL="C.UTF-8"

# Install Trivy
ARG TRIVY_VERSION=0.76.0
RUN curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin v$TRIVY_VERSION

# Install OpenCode
RUN curl -fsSL https://opencode.ai/v2/install | bash
