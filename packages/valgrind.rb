require 'buildsystems/autotools'

class Valgrind < Autotools
  description 'Valgrind is an instrumentation framework for building dynamic analysis tools.'
  homepage 'https://valgrind.org/'
  version '3.28.1'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://sourceware.org/git/valgrind.git'
  git_hashtag "VALGRIND_#{version.gsub('.', '_')}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9694f4d31de8610e56e6d356543b804a2182c23ca470bbaf2f47049c36c94b68',
     armv7l: '9694f4d31de8610e56e6d356543b804a2182c23ca470bbaf2f47049c36c94b68',
       i686: '7f00670d3849cccf84e5091d241263ddd840f328e51fc8ece87d83f7c6808e4e',
     x86_64: '16e6c3c6bc8b40115104d49c66a0aa5280e8dc315b65e2da5ec3a991752f4c9d'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  no_lto
  case ARCH
  when 'aarch64', 'armv7l'
    arch_flags_override
  end
  autotools_configure_options (ARCH == 'x86_64' ? '--enable-only64bit' : '--enable-only32bit').to_s
end
