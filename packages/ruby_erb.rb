require 'buildsystems/ruby'

class Ruby_erb < RUBY
  description 'An easy to use but powerful templating system for Ruby.'
  homepage 'https://github.com/ruby/erb'
  version "6.1.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '478a7fad07401ec62e83561ab72bbbcf4837c5ac7094592bf6273c890ba8e672',
     armv7l: '478a7fad07401ec62e83561ab72bbbcf4837c5ac7094592bf6273c890ba8e672',
       i686: '9c18c69c618f55f6a4dd93fca578f79017a577b70cbd726958420cfcaee79720',
     x86_64: '9b04d0188ecd97a2673aa2495343cd83b231c76d5e28cf634149512deff14a6b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_cgi' # R

  conflicts_ok
  gem_compile_needed
end
