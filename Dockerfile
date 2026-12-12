# Get access to devkitppc tools
FROM devkitpro/devkitppc:latest

# Install wibo
RUN curl -L https://github.com/decompals/wibo/releases/latest/download/wibo-x86_64 > /usr/bin/wibo \
    && chmod +x /usr/bin/wibo

# Install mwcc
RUN mkdir /mwcc && curl -L https://files.decomp.dev/compilers_20250812.zip | bsdtar -xvf- -C /mwcc

# Install apt packages
RUN apt-get update && apt-get install -y python3-venv wget lsb-release software-properties-common

# Install LLVM 23
RUN wget https://apt.llvm.org/llvm.sh && chmod +x llvm.sh && sudo ./llvm.sh 23 all

SHELL ["/bin/bash", "-c"]
