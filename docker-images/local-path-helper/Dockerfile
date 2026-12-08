FROM rockylinux/rockylinux:9
LABEL maintainer 'Trey Dockendorf <tdockendorf@osc.edu>'

USER 0
RUN dnf install -y nfs4-acl-tools && \
    dnf clean all && \
    rm -rf /var/cache/dnf

