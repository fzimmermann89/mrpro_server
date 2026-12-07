# MRpro Open Recon Server
ARG CUDA_VERSION=11.8.0
ARG UBUNTU_VERSION=22.04
FROM nvidia/cuda:${CUDA_VERSION}-base-ubuntu${UBUNTU_VERSION}

# Python
RUN apt-get update && apt-get install --no-install-recommends -y \
        python3-pip git && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Torch
ARG TORCH_VERSION=2.7.1
ARG TORCH_VARIANT=cpu
RUN python3 -m pip --no-cache-dir install \
        --index-url https://download.pytorch.org/whl/${TORCH_VARIANT}\
        torch==${TORCH_VERSION} torchvision
       
# MR2 revision with support for in-memory ISMRMRD acquisitions
ARG MR2_REVISION=8f740c7a94e9be44c4e225efdbad3e02c73e83b8
RUN python3 -m pip --no-cache-dir install \
        requests platformdirs
RUN python3 -m pip --no-cache-dir install \
        "mr2 @ git+https://github.com/fzimmermann89/mr2.git@${MR2_REVISION}"


# MRpro Server
WORKDIR /home
COPY *.py /home/mrpro_server/
CMD ["python3", "/home/mrpro_server/server.py"]

# Metadata
ARG VERSION
ARG CONFIG
LABEL maintainer="PTB"
LABEL org.opencontainers.image.ref.name="mrpro_openrecon"
LABEL org.opencontainers.image.description="MRpro Open Recon"
LABEL org.opencontainers.image.url="https://github.com/fzimmermann89/mr2"
LABEL org.opencontainers.image.authors="PTB"
LABEL org.opencontainers.image.version=${VERSION}
LABEL com.siemens-healthineers.magneticresonance.openrecon.metadata:1.1.0=${CONFIG}







