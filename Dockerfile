FROM ruby:3.0.3-bullseye

# Node 16 (required by webpack 4 / webpacker 5) + yarn, taken from the official node image
COPY --from=node:16-bullseye /usr/local/bin/node /usr/local/bin/node
COPY --from=node:16-bullseye /usr/local/lib/node_modules /usr/local/lib/node_modules
COPY --from=node:16-bullseye /opt/yarn-* /opt/yarn
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && ln -s /opt/yarn/bin/yarn /usr/local/bin/yarn

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

COPY . .

COPY docker-entrypoint.sh /usr/bin/docker-entrypoint.sh
RUN chmod +x /usr/bin/docker-entrypoint.sh
ENTRYPOINT ["docker-entrypoint.sh"]

EXPOSE 3000
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
