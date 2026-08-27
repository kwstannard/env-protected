# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "env-protected"
  spec.version = "0.1.0"
  spec.authors = ["Kelly Wolf Stannard"]
  spec.email = ["kwstannard@gmail.com"]

  spec.summary = "Protect ENV vars from subprocesses."
  spec.description = <<~DPTN
    Protect ENV vars from subprocesses. This removes a set of vars from the env
    and re-inserts them within blocks passed to #with.

    Framework-agnostic. Adds methods to ENV to be more discoverable.

    Usage:

    ENV["MY_KEY"] # => "secret"
    ENV.protect!("MY_KEY")
    ENV["MY_KEY"] # => nil
    ENV.with("MY_KEY") { ENV["MY_KEY"] } # => "secret"
  DPTN
  spec.homepage = "TODO: Put your gem's website or public repo URL here."
  spec.required_ruby_version = ">= 3.2.0"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "TODO: Put your gem's public repo URL here."
  spec.metadata["changelog_uri"] = "TODO: Put your gem's CHANGELOG.md URL here."

  spec.files = ["lib/env/protected.rb"]
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
