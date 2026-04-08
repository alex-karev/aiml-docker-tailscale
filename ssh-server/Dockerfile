FROM pytorch/pytorch:2.9.1-cuda13.0-cudnn9-runtime

# Setup the environment
ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

# Set apt mirrors
RUN sed -i 's@archive.ubuntu.com@mirrors.ustc.edu.cn@g' /etc/apt/sources.list && \
    sed -i 's@security.ubuntu.com@mirrors.ustc.edu.cn@g' /etc/apt/sources.list && \
    sed -i 's@ports.ubuntu.com@mirrors.ustc.edu.cn@g' /etc/apt/sources.list

# Install server applications
RUN apt-get update && apt-get install -y \
    openssh-server \
    sudo \
    curl \
    git \
    language-pack-zh-hans \
    language-pack-zh-hans-base \
    && locale-gen zh_CN.UTF-8 \
    && rm -rf /var/lib/apt/lists/*

# Set pip mirror and upgrade pip
RUN pip config set global.index-url https://pypi.mirrors.ustc.edu.cn/simple/ \
    && pip config set global.trusted-host pypi.mirrors.ustc.edu.cn \
    && pip install --upgrade pip

# Copy requirements (caching)
COPY requirements.txt /tmp/requirements.txt

# Install packages from requirements.txt
RUN pip install -r /tmp/requirements.txt && rm /tmp/requirements.txt

# Create necessary directories
RUN mkdir -p /var/run/sshd /run/sshd && \
    chmod 0755 /var/run/sshd && \
    chmod 0755 /run/sshd

# Configure SSH to allow root login with password
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Set container environment
ENV TORCH_CUDA_ARCH_LIST=8.0;8.6;9.0
ENV LANG=zh_CN.UTF-8
ENV LANGUAGE=zh_CN:zh
ENV LC_ALL=zh_CN.UTF-8
ENV HF_HOME=/workspace/.hf
ENV HF_ENDPOINT=https://hf-mirror.com
WORKDIR /workspace


# Copy entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Set command
ENTRYPOINT ["/entrypoint.sh"]
CMD ["/usr/sbin/sshd", "-D", "-e"]
