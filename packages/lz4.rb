require 'buildsystems/meson'

class Lz4 < Meson
  description 'LZ4 is lossless compression algorithm, providing compression speed at 400 MB/s per core (0.16 Bytes/cycle).'
  homepage 'https://lz4.org/'
  version '1.12.0'
  license 'BSD-2 and GPL-2'
  compatibility 'all'
  source_url 'https://github.com/lz4/lz4.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3d77b08a51ab30dd5a8de3d07876ccab2154525754d4dba0a74f87723c3e4405',
     armv7l: '3d77b08a51ab30dd5a8de3d07876ccab2154525754d4dba0a74f87723c3e4405',
       i686: 'f7a3fa61e52bf9fa211382781b6073130a8534caccb046881de6bef26a438106',
     x86_64: 'e23c3463938f176880deb720b0563b514c031c8e4d266f31fd0d48f83e725e3c'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  meson_options '-Dprograms=true'

  meson_build_relative_dir 'build/meson'
end
