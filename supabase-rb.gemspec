# frozen_string_literal: true

require_relative "lib/supabase/version"

Gem::Specification.new do |spec|
  spec.name = "supabase-rb"
  spec.version = Supabase::VERSION
  spec.authors = ["Supabase"]
  spec.email = ["support@supabase.io"]

  spec.summary = "Ruby client for Supabase"
  spec.description = "Ruby client for Supabase: Auth, PostgREST, Storage, Edge Functions, and " \
                     "Realtime exposed through a single Supabase.create_client(supabase_url:, " \
                     "supabase_key:) factory, mirroring supabase-py's create_client()."
  spec.homepage = "https://supabase-ruby.dev"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/supabase-ruby/supabase-rb"
  spec.metadata["documentation_uri"] = "https://supabase-ruby.dev/reference"
  spec.metadata["changelog_uri"] = "https://github.com/supabase-ruby/supabase-rb/blob/master/CHANGELOG.md"
  spec.metadata["bug_tracker_uri"] = "https://github.com/supabase-ruby/supabase-rb/issues"

  spec.files = Dir[
    "lib/supabase.rb",
    "lib/supabase-auth.rb",
    "lib/supabase/**/*.rb",
    "lib/supabase/README.md",
    "lib/supabase/**/README.md",
    "LICENSE"
  ]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", "~> 2.0"
  spec.add_dependency "faraday-follow_redirects", "~> 0.3"
  spec.add_dependency "faraday-gzip", "~> 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "jwt", "~> 2.8"
  # websocket-client-simple powers the default Realtime transport so
  # `Supabase.create_client(...).realtime.channel(...).subscribe { }` works
  # out of the box (US-012). Async users still pin `async-websocket` as a
  # dev dep and inject it via `Realtime::Client.new(transport: ...)`.
  spec.add_dependency "websocket-client-simple", "~> 0.9"

  spec.add_development_dependency "rspec", "~> 3.12"
  spec.add_development_dependency "simplecov", "~> 0.22"
  spec.add_development_dependency "simplecov-lcov", "~> 0.8"
  spec.add_development_dependency "webmock", "~> 3.19"
  spec.add_development_dependency "faker", "~> 3.2"
  spec.add_development_dependency "async", "~> 2.0"
  spec.add_development_dependency "async-http-faraday", "~> 0.20"
  spec.add_development_dependency "async-websocket", "~> 0.30"
  # Optional: enables EdDSA/Ed25519 JWT verification in get_claims so that
  # algorithm's live verify path is exercised in the test suite. Requires the
  # system `libsodium` library. The EdDSA spec still self-skips if this can't be
  # loaded, so this stays a soft/test-only dependency.
  spec.add_development_dependency "rbnacl", "~> 7.1"
end
