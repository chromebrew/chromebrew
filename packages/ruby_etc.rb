require 'buildsystems/ruby'

class Ruby_etc < RUBY
  description 'Provides access to information typically stored in unix /etc directory.'
  homepage 'https://github.com/ruby/etc'
  version "1.5.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'd4ee05c037cb8c81dfd356d2595761df7e6c09f22467ed442255d7626dc44368',
     armv7l: 'd4ee05c037cb8c81dfd356d2595761df7e6c09f22467ed442255d7626dc44368',
       i686: 'f65e2aef9172bb7ac6bcfd020cd105709f0d65a911295d9e491a6321120888d5',
     x86_64: '8fc841f8328339000e9a1e86b6110af39086976f47bcdb330b9d908fe45982b4'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end
