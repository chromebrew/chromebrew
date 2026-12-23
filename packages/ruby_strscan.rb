require 'buildsystems/ruby'

class Ruby_strscan < RUBY
  description 'Provides lexical scanning operations on a String.'
  homepage 'https://github.com/ruby/strscan'
  version "3.2.1-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '1348c01fecf680c83685981230df5440ec9c55ebbeb132409e79414bc80ef267',
     armv7l: '1348c01fecf680c83685981230df5440ec9c55ebbeb132409e79414bc80ef267',
       i686: 'e39846eaf614d86e61ba21b2c42e74ae582608280f850c5fb31934e9cd35be95',
     x86_64: '32cd8650c86564906581c87b6c74a058f4ba1a9da0c91fd6cf98b8e6accb3a53'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
  no_source_build
end
