require 'buildsystems/autotools'

class Memcached < Autotools
  description 'Memcached is an in-memory key-value store for small chunks of arbitrary data (strings, objects) from results of database calls, API calls, or page rendering.'
  homepage 'https://memcached.org/'
  version '1.6.47'
  license 'BSD'
  compatibility 'all'
  source_url "https://memcached.org/files/memcached-#{version}.tar.gz"
  source_sha256 '1a8ecf423b528147f8fb7a1ef36228e09e705ca58f8f8aa2efc09e7d43b5b13e'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '885e3f64593004a3e947b34e86badd9dfb5113172bea615fb91f0c073272b857',
     armv7l: '885e3f64593004a3e947b34e86badd9dfb5113172bea615fb91f0c073272b857',
       i686: 'c42b1e7460ffa5aa6fcd0ba2c1a1d12a06e228c7604e2d4db32a636046f0e25a',
     x86_64: 'b578d85dc5bdd8a4b63e12d7db7652a6230aaff85ce46abae4a592dfff148aef'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libevent' => :executable
end
