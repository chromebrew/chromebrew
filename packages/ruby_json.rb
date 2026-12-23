require 'buildsystems/ruby'

class Ruby_json < RUBY
  description 'This is a JSON implementation as a Ruby extension in C.'
  homepage 'https://flori.github.io/json'
  version "3.3.2-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'fa8531e9c87fb16f69433988468318b78b7be5fd5163395473baaa2e3c63fc35',
     armv7l: 'fa8531e9c87fb16f69433988468318b78b7be5fd5163395473baaa2e3c63fc35',
       i686: '13d351ad5e364ce1de7e58019caeb872476ac6b9aa50120c935279f843df4934',
     x86_64: '3cf5d8ff4d79ec040ccb619ea76b4c1403cf3ee144c46a531a0d9687e2030ff3'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end
