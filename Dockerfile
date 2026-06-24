FROM node:20-alpine

# Set working directory
WORKDIR /usr/src/app

# Copy package configurations
COPY package*.json ./

# Install production dependencies
RUN npm install --only=production

# Copy application files with ownership assigned to non-root user node
COPY --chown=node:node server.js ./

# Run container as non-root user node
USER node

# Expose server port
EXPOSE 3000

# Start command
CMD [ "node", "server.js" ]