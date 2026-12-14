require 'buildsystems/ruby'

class Ruby_strscan < RUBY
  description 'Provides lexical scanning operations on a String.'
  homepage 'https://github.com/ruby/strscan'
  version "3.2.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'fb5ac1c25a37152c676d945b62aa4e80fb8424d0b9b830b7b563cd258444066b',
     armv7l: 'fb5ac1c25a37152c676d945b62aa4e80fb8424d0b9b830b7b563cd258444066b',
       i686: 'ec2f4a357f777926f602f9ec408e0bf654b39139b49bd13d493619e22d96cc4a',
     x86_64: '9d494ba3f8f7e1d5657c262c6c3106714220d8a3e288b201f1d001e8aad0732e'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
  no_source_build
end
