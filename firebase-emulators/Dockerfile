FROM local_dev AS builder
FROM debian

COPY --from=builder /usr/local/bin/localproxy /usr/local/bin/localproxy

ARG TARGETPLATFORM

USER root

RUN java -version && javac -version

ARG non_root_user=firebase
ARG uid=1000
ARG gid=1000

# 👤 Rename non root user
RUN usermod -l ${non_root_user} ${NON_ROOT_USER} \
    && groupmod -n ${non_root_user} ${NON_ROOT_USER} \
    && \
    echo "${non_root_user}:${non_root_user}" | chpasswd && \
    adduser ${non_root_user} sudo && \
    echo "${non_root_user} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${non_root_user} && \
    chmod 0440 /etc/sudoers.d/${non_root_user}

USER ${non_root_user}
ENV NON_ROOT_USER=${non_root_user}

WORKDIR /home/debian

ENV NVM_DIR=/home/debian/nvm

ARG nvm_version=0.40.1
ARG node_version=22.14.0
RUN --mount=type=cache,id=local-github-actions-${TARGETPLATFORM}-npm-cache,target=/home/debian/.npm,sharing=locked,uid=${uid},gid=${gid} \
    --mount=type=cache,id=local-github-actions-${TARGETPLATFORM}-node-gyp,target=/home/debian/.cache/node-gyp,sharing=locked,uid=${uid},gid=${gid} \
    set -e ; \
    # 
    mkdir -p ${NVM_DIR} ; \
    #
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v${nvm_version}/install.sh | bash - ; \
    . ${NVM_DIR}/nvm.sh ; \
    nvm install ${node_version} ; \
    nvm alias default ${node_version} ; \
    nvm use default ;  \
    # 
    npm install -g \
    firebase-tools \
    depcheck \
    npm-check-updates \
    npm-check \
    npm

ENV NODE_PATH=${NVM_DIR}/versions/node/v${node_version}/lib/node_modules
ENV PATH=${NVM_DIR}/versions/node/v${node_version}/bin:$PATH

RUN for svc in firestore database pubsub storage ui ; do \
    firebase --version && firebase setup:emulators:$svc ; \
    done

ENV CHOKIDAR_USEPOLLING=true

ENV FIREBASE_AUTH_EMULATOR_HOST=localhost:9099
ENV PUBSUB_EMULATOR_HOST=localhost:8085
ENV FIRESTORE_EMULATOR_HOST=localhost:8090

COPY container/install.sh    /usr/local/bin/firebase-emulators-install.sh
COPY container/forward-loopback-port.sh /usr/local/bin/forward-loopback-port.sh

COPY container/entrypoint.sh /usr/local/bin/firebase-emulators-entrypoint.sh
ENTRYPOINT [ "firebase-emulators-entrypoint.sh" ]
COPY container/emulators-run.sh /usr/local/bin/firebase-emulators-run.sh
CMD [ "firebase-emulators-run.sh" ]