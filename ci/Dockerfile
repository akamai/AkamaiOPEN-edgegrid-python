FROM python:3-alpine3.19
ENV DEBIAN_FRONTEND=noninteractive

# https://github.com/pyenv/pyenv/wiki#suggested-build-environment
RUN apk add --no-cache git bash build-base libffi-dev openssl-dev bzip2-dev zlib-dev xz-dev readline-dev sqlite-dev tk-dev
RUN apk add --no-cache curl
RUN pip install --no-cache-dir tox

# pyenv lives outside /root and is world-readable, so the container can run as an arbitrary non-root user.
ENV PYENV_ROOT="/opt/pyenv"
RUN curl https://pyenv.run | bash
ENV PATH="$PYENV_ROOT/shims:$PYENV_ROOT/bin:$PATH"
# The versions are set in pyenv's global file rather than via PYENV_VERSION, because tox does not pass that variable
# to its interpreter discovery.
RUN pyenv install 3.11 3.12 3.13 3.14 && pyenv global 3.11 3.12 3.13 3.14 && chmod -R a+rX "$PYENV_ROOT"
