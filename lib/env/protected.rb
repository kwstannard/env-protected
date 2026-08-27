# frozen_string_literal: true

require_relative "protected/version"

module Env
  module Protected
    WARN = <<~WARN
      ENV protect called with unknown keys: %s
      at %s
    WARN

    def protect!(*vars)
      @protected = slice(*vars)

      (vars - @protected.keys)
        .then { warn(WARN % [it.join(", "), caller[2]]) if it.any? }

      reject! { |k, _| vars.any?(k) }
    end

    def with(*vars, &blk)
      (vars - @protected.keys)
        .then { warn(WARN % [it.join(", "), caller[2]]) if it.any? }

      env = to_h
      merge!(@protected.slice(*vars))
      yield
    ensure
      replace(env)
    end
  end
end

ENV.extend(Env::Protected)
