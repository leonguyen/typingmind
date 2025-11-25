FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json yarn.lock ./
RUN yarn install --frozen-lockfile
COPY . .

FROM node:18-alpine
WORKDIR /app
RUN npm i -g serve
COPY --from=build /app/src ./src
EXPOSE 3000
ENV PORT=3000
CMD ["serve", "-s", "src", "-l", "env:PORT"]
