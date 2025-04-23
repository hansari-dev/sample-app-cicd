# Use official Node.js LTS image
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Copy package files and install dependencies
COPY src/package.json ./
RUN npm install --production

# Copy application source
COPY src/ ./

# Expose port and run
EXPOSE 3000
CMD ["npm", "start"]