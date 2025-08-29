# --- Stage 1: Build the Angular application ---
# Use a Node.js image to build the app
FROM node:18 as build

# Set the working directory
WORKDIR /usr/src/app

# Copy package.json and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the application files
COPY . .

# Build the application for production
RUN npm run build

# --- Stage 2: Serve the application with Nginx ---
# Use a lightweight Nginx web server
FROM nginx:alpine

# Copy the built files from the 'build' stage to Nginx's web root directory
# Replace 'ims' if your project name in angular.json is different
COPY --from=build /usr/src/app/dist/ims-angular /usr/share/nginx/html

# Expose port 80 for the web server
EXPOSE 80

# Nginx will automatically start when the container runs
