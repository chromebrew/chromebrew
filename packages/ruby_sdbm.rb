require 'buildsystems/ruby'

class Ruby_sdbm < RUBY
  description 'Provides a simple file-based key-value store with String keys and values.'
  homepage 'https://github.com/ruby/sdbm'
  version "1.0.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '0c72a386bd8ee622f046eed3ce905dc3504f337102ad50b279ee088306e4aae7',
     armv7l: '0c72a386bd8ee622f046eed3ce905dc3504f337102ad50b279ee088306e4aae7',
       i686: 'f748f1883353c7b18caac107e020f4657eedca7acbfd36471623e269bdf137d2',
     x86_64: 'd8fd7c4003873b823b085d30af47dae673e287fc7fe179c8241c8e0a639dad37'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
