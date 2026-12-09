require 'buildsystems/ruby'

class Ruby_psych < RUBY
  description '| psych is a yaml parser and emitter.'
  homepage 'https://github.com/ruby/psych'
  version "5.5.2-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '34ee2037f3a576fa8e0a7fa480f8f610cba2796127983036ad74493e9fb35f41',
     armv7l: '34ee2037f3a576fa8e0a7fa480f8f610cba2796127983036ad74493e9fb35f41',
       i686: '7a57c92717fa3099c0443b9543343b9834c8634e36e2622caf3233f669f6f4b6',
     x86_64: 'cb3f66b1265fa95073bbb9a7d1aa0a3a6c0d18c90584cc2c36352695d5cb455d'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libyaml' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_stringio' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end
