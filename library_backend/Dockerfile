# Stage 1: Build the release
FROM elixir:1.14-alpine AS build

# Install build dependencies
RUN apk add --no-cache build-base git

WORKDIR /app

# Install hex + rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Set build ENV
ENV MIX_ENV=prod

# Copy mix.exs and mix.lock
COPY mix.exs mix.lock ./

# Install mix dependencies
RUN mix deps.get --only $MIX_ENV
RUN mix deps.compile

# Copy configuration
COPY config config

# Copy source code
COPY lib lib
# COPY priv priv (Assuming priv exists, though we have no assets, we might have migrations)
COPY priv priv

# Compile the release
RUN mix compile

# Generate the release
RUN mix release

# Stage 2: Run the server
FROM alpine:3.17

RUN apk add --no-cache libstdc++ ncurses-libs

WORKDIR /app

COPY --from=build /app/_build/prod/rel/library ./
COPY entrypoint.sh ./

ENV PHX_SERVER=true

CMD ["./entrypoint.sh"]
