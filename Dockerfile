FROM node:22-alpine
WORKDIR /app
COPY khan-alharir-catalog.zip /tmp/site.zip
RUN apk add --no-cache unzip && unzip /tmp/site.zip -d /app && rm /tmp/site.zip
ENV NODE_ENV=production
CMD ["npm", "start"]
RUN sed -i 's/editor\.reset();/HTMLFormElement.prototype.reset.call(editor);/' /app/public/admin.js
