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
    aarch64: '85c522436a87140ffc4ad14b9a17afcba8017145869d3a39eb5b9b20fc28ee09',
     armv7l: '85c522436a87140ffc4ad14b9a17afcba8017145869d3a39eb5b9b20fc28ee09',
       i686: '702d054840b8b337564b7888833b4dd8a385e7e1adc86ce6200de11d9cf565ff',
     x86_64: '07dffd6b6f9b1eb92c32ab08e4ccfe7dc8ee95b577e5e9a7835c4b0e670d91bf'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
