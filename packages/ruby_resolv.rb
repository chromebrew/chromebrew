require 'buildsystems/ruby'

class Ruby_resolv < RUBY
  description 'Thread-aware dns resolver library in ruby.'
  homepage 'https://github.com/ruby/resolv'
  version "0.8.2-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'a75c34a5a9ee195a6d4d75514dcbb8ef7e8d3680bf36728cfaf82374919de6cb',
     armv7l: 'a75c34a5a9ee195a6d4d75514dcbb8ef7e8d3680bf36728cfaf82374919de6cb',
       i686: 'de4b4c08041b2a2103bbf46f0033d7ac1e0449b284ed90bc4dbcf596ed6d29f5',
     x86_64: '5191065320d8152df92a89286690fc23a830faeb1cd59ee901f46c6691de76fc'
  })

  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
