require 'buildsystems/ruby'

class Ruby_readline_ext < RUBY
  description 'Provides an interface for GNU Readline and Edit Line (libedit).'
  homepage 'https://github.com/ruby/readline-ext'
  version "0.2.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '98d63020312b1d699a9860ced3876564ecd6438c41684fb6ed3728bc16f4f020',
     armv7l: '98d63020312b1d699a9860ced3876564ecd6438c41684fb6ed3728bc16f4f020',
       i686: '98e8e734e5479f3cfb9e5b4f5f6cea65d6654c2aff99f6712472f79fdcc6184d',
     x86_64: '87e7d6628e5999e558e56229de5b47a01378073af9f5c07454c44200a4e39207'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ncurses' => :library
  depends_on 'readline' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end
