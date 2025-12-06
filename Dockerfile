# ---------- Build stage ----------
FROM elixir:1.19-alpine AS build

# Install build tools and hex/rebar
RUN apk add --no-cache build-base git \
  && mix local.hex --force \
  && mix local.rebar --force

ENV MIX_ENV=prod

WORKDIR /app

# Copy mix files and (optionally) config first for caching
COPY mix.exs mix.lock ./
#COPY config config

# Get deps and compile
RUN mix deps.get --only prod \
  && mix deps.compile

# Copy app source
COPY lib lib

# Compile and build release
RUN mix compile \
  && mix release

# ---------- Runtime stage ----------
FROM erlang:27-alpine AS runtime

ENV LANG=en_US.UTF-8

WORKDIR /app

# Copy the release from the build stage
# (directory name must match your :app in mix.exs, i.e. app: :dumb_boi)
COPY --from=build /app/_build/prod/rel/dumb_boi ./

# Expose HTTP port
EXPOSE 4000

# Default command: run the release
CMD ["bin/dumb_boi", "start"]

