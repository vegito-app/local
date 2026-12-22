#!/bin/sh
# Usage: sh firebase-emulators/test/smoke.sh IMAGE
set -eu
docker run --rm --pull=never --entrypoint /bin/sh "${1:?expected local image tag}" -ec '
    test "$(id -un)" = firebase
    test -x /usr/local/bin/localproxy
    java -version
    javac -version | grep -E "^javac 25([.]|$)"
    java -XshowSettings:properties -version 2>&1 | grep -E "java.specification.version = 25$"
    cd "$(mktemp -d)"
    cat >firebase.json <<EOF
{"emulators":{"firestore":{"port":8090},"pubsub":{"port":8085},"ui":{"enabled":false}}}
EOF
    firebase --version
    timeout 180 firebase emulators:exec --project demo-vegito --only firestore,pubsub \
        "nc -z 127.0.0.1 8090 && nc -z 127.0.0.1 8085"
'
