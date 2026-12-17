FROM node:22-bookworm-slim

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 python3-venv postgresql-client ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY package*.json ./
RUN echo "EasyPanel rebuild R34" && npm install --omit=dev --no-audit --no-fund

COPY scripts/requirements.txt /tmp/requirements.txt
RUN python3 -m venv /opt/colafix-venv \
    && /opt/colafix-venv/bin/pip install --no-cache-dir -r /tmp/requirements.txt

COPY . .

# O EasyPanel fornece GIT_SHA na compilação; a data indica a geração da imagem.
ARG GIT_SHA
RUN echo "Bagged cement receipt separate product OC 2026-12-17-r34" && GIT_SHA="$GIT_SHA" node scripts/write-build-info.mjs

ENV NODE_ENV=production \
    PORT=8080 \
    HOST=0.0.0.0 \
    MRP_PYTHON=/opt/colafix-venv/bin/python

EXPOSE 8080

CMD ["node", "server.mjs"]

# Redeploy: weekly cement calendar weekend visibility

# Redeploy: PD IMPLANTADO status display 2026-11-30

# Redeploy: separate PD Implantado and Agendado statuses

# Redeploy retry: PD Implantado and Agendado separate options

# Redeploy: distinguish PD Implantado color from Agendado

# Redeploy: functional cement resale pricing table

# Redeploy retry: ten-column cement resale pricing table

# Redeploy: allow split deliveries and confirm duplicate purchase orders

# Redeploy retry 2026-11-30: purchase order duplicate confirmation

# Redeploy 2026-12-02: company-specific bulk cement contracts and monthly orders

# Redeploy 2026-12-02: contract editing and uniform form controls

# Redeploy 2026-12-02: compact dark contract pencil button

# Redeploy 2026-12-03: editable MRP Excel export with status dropdown

# Redeploy 2026-12-03: retry MRP Excel publication

# Redeploy 2026-12-03: in-app editable purchase control
