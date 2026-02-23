FROM nodered/node-red:4.1.0

# Копируем package.json с установленными нодами
#COPY package.json /data/package.json

COPY package*.json /data/

RUN npm ci --omit=dev --unsafe-perm

# RUN npm install --unsafe-perm --no-update-notifier --no-fund --only=production

COPY settings.js /data/settings.js