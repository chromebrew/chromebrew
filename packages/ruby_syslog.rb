require 'buildsystems/ruby'

class Ruby_syslog < RUBY
  description 'Ruby interface for the posix system logging facility.'
  homepage 'https://github.com/ruby/syslog'
  version "0.4.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '4698a9c11d2cc3efdb12cc164da57bcc92145df91e6180bfef4c39bac053a70c',
     armv7l: '4698a9c11d2cc3efdb12cc164da57bcc92145df91e6180bfef4c39bac053a70c',
       i686: 'a22ae0e5128ee3cb450b7b77facd70e9ec4cb8c624a20e47008f5776695dd561',
     x86_64: '18681d3cae7454ea5da662b1a0c637668c29932f6b4a95a3c759b79d529dec8f'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
