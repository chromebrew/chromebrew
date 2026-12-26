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
    aarch64: 'd3b7d9cbb38e6975a9d650296d85f087e91086f0e6bbb86434df5e45e21882d9',
     armv7l: 'd3b7d9cbb38e6975a9d650296d85f087e91086f0e6bbb86434df5e45e21882d9',
       i686: '9866e71102c01dc176a1602950e68e79d4f8ad12db18942c77420ad0e0805b18',
     x86_64: '70dab93537ab8b0f38bb2bcac41bb5d2198ee558800bf5ffcd6b4e98ae975d74'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
  no_source_build
end
