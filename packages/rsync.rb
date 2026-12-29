require 'buildsystems/autotools'

class Rsync < Autotools
  description 'rsync is an open source utility that provides fast incremental file transfer.'
  homepage 'https://rsync.samba.org/'
  version '3.5.3'
  license 'GPL-3'
  compatibility 'all'
  # source_url 'https://github.com/RsyncProject/rsync'
  # git_hashtag "v#{version}"
  source_url "https://rsync.samba.org/ftp/rsync/src/rsync-#{version}.tar.gz"
  source_sha256 '5e7bf581746e89bceb8f07ee0737e8e507ce8502a939354a24da1411c4dc8446'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b45c4db3820134502a8c38709833cafca6d7887c2e1b2e4e1270f0e761720254',
     armv7l: 'b45c4db3820134502a8c38709833cafca6d7887c2e1b2e4e1270f0e761720254',
       i686: '5554779f3f0b39f99dd581c1198d441687f7e6583da53cede689db205ef5bd46',
     x86_64: 'a48b75354fbd5e23b59eb49f3793e6c2973bfbf90e9b7c606b2f01c8200cda65'
  })

  depends_on 'acl' => :executable
  depends_on 'attr' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libiconv' => :executable
  depends_on 'libidn2' => :executable
  depends_on 'lz4' => :executable
  depends_on 'openssl' => :executable
  depends_on 'popt' => :executable
  depends_on 'py3_cmarkgfm' => :build
  depends_on 'xxhash' => :executable
  depends_on 'zstd' => :executable

  autotools_configure_options '--disable-openat2'
end
