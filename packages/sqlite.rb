require 'buildsystems/autotools'

class Sqlite < Autotools
  description 'SQLite is a self-contained, high-reliability, embedded, full-featured, public-domain, SQL database engine.'
  homepage 'https://www.sqlite.org/'
  version '3.55.0'
  license 'public-domain'
  compatibility 'all'
  source_url 'https://github.com/sqlite/sqlite.git'
  git_hashtag "version-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ade9d48ce2d3b66f74879990da6602943b55a59bade5c9280f0714500473108d',
     armv7l: 'ade9d48ce2d3b66f74879990da6602943b55a59bade5c9280f0714500473108d',
       i686: '674675e4246bde7f5b3209007273b8ebb11b425106ed71b487a71a45de7d7a8b',
     x86_64: '1910ded15917f80b06098e8eeae1aa13a7e74b3940deede9bb81fd630d55a9d0'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libedit' => :executable
  depends_on 'ncurses' => :executable
  depends_on 'readline' => :build
  depends_on 'zlib' => :library

  autotools_configure_options '--enable-rtree \
    --enable-shared \
    --enable-editline \
    --enable-readline \
    --enable-fts3 \
    --enable-fts4 \
    --enable-fts5 \
    --enable-session'
end
