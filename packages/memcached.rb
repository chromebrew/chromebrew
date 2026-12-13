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
    aarch64: '0c72a6f8ad2e9719d9b9e772e8b5bf5a407774e8310dee249e77a397e3488e00',
     armv7l: '0c72a6f8ad2e9719d9b9e772e8b5bf5a407774e8310dee249e77a397e3488e00',
       i686: '5969663a223a20076f6db191341b3e7038a4b0cd4eea364ea05d84d0e7d18b40',
     x86_64: 'd1c355d95382cf81e8beafe9124ac91be3abea3e53781225966795f43b33ad94'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libevent' => :executable
end
