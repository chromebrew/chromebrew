require 'buildsystems/autotools'

class Zsh < Autotools
  description 'Zsh is a shell designed for interactive use, although it is also a powerful scripting language.'
  homepage 'https://zsh.sourceforge.io/'
  version '5.9.3'
  license 'ZSH and GPL-2'
  compatibility 'all'
  source_url "https://downloads.sourceforge.net/project/zsh/zsh/#{version}/zsh-#{version}.tar.xz"
  source_sha256 '460a07591097aab196da8befad6941e9495bd8412d1470e2fc3fac6b74d40c26'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '66f318c2a5666163dc00fcac20e4d014c706ab61aefd3f05b17f17ca737c09e2',
     armv7l: '66f318c2a5666163dc00fcac20e4d014c706ab61aefd3f05b17f17ca737c09e2',
       i686: '47a14cf6ee663206b0ebd63779dfdfd797e50e2946efa2088e422c19677bdc6f',
     x86_64: '24cc9bd984ddee543bfbc7cc97a5b100c853dd76699afcbaa6fa3553cd9c8079'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'gdbm' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libcap' => :library
  depends_on 'ncurses' => :library
  depends_on 'pcre' => :library
  depends_on 'pcre2' => :library

  autotools_configure_options ' \
    --enable-zsh-mem \
    --enable-pcre \
    --enable-cap \
    --enable-gdbm \
    --enable-multibyte'
end
