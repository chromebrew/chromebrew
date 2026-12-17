require 'buildsystems/cmake'

class Sngrep < CMake
  description 'An Ncurses SIP Messages flow viewer'
  homepage 'https://github.com/irontec/sngrep'
  version '1.10.1'
  license 'GPL-3'
  compatibility 'all'
  source_url 'https://github.com/irontec/sngrep.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '26c6c14e0760dab3958e45d279a28b13e4185476ce2fbaa72ba1dd81ce86a446',
     armv7l: '26c6c14e0760dab3958e45d279a28b13e4185476ce2fbaa72ba1dd81ce86a446',
       i686: '5f78bdafd921b7a2b6baab0cecfadf5066923bc7e91bdc8d8794501e6e97efe1',
     x86_64: '0ca7be7ed0e6302db9d6046e87382083a25ff464ca0b3d6968513e6e118b7c37'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libpcap' => :executable
  depends_on 'ncurses' => :executable
  depends_on 'openssl' => :executable
  depends_on 'pcre2' => :executable

  def self.patch
    # Fix error: implicit declaration of function ‘sng_strncpy’; did you mean ‘strncpy’?
    system "find -name '*.c' -exec sed -i 's,sng_strncpy,strncpy,g' {} +"
  end

  cmake_options '-DWITH_OPENSSL=ON -DWITH_PCRE2=ON -DUSE_IPV6=ON -DDISABLE_LOGO=ON'
end
