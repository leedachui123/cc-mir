FROM node:22-alpine

RUN apk add --no-cache git curl bash

RUN npm config set registry https://registry.npmmirror.com && \
    npm install -g @anthropic-ai/claude-code @dingpx/claude-code-switch

RUN mkdir -p /workspace
WORKDIR /workspace

CMD ["/bin/bash"]
