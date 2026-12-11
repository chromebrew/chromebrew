# Adapted from Arch Linux libabigail PKGBUILD at:
# https://aur.archlinux.org/cgit/aur.git/plain/PKGBUILD?h=libabigail

require 'buildsystems/autotools'

class Libabigail < Autotools
  description 'ABI Generic Analysis and Instrumentation Library'
  homepage 'https://sourceware.org/libabigail/'
  version "3.1-#{CREW_PY_VER}"
  license 'Apache'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://sourceware.org/git/libabigail.git'
  git_hashtag "libabigail-#{version.split('-').first}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f3930072e3796e8cec24abd7b3afcb62785f0e5ce5777d630ab05149757c247b',
     armv7l: 'f3930072e3796e8cec24abd7b3afcb62785f0e5ce5777d630ab05149757c247b',
     x86_64: 'c72568013a89dbafa1c9a0db1ec671a850059e749f7257125766da42f742ab43'
  })

  depends_on 'binutils' => :library
  depends_on 'elfutils' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'gdb' => :executable
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libxml2' => :library
  depends_on 'python3' => :build
  depends_on 'sphinx' => :build
  depends_on 'xxhash' => :library
  depends_on 'xzutils' => :library
  depends_on 'zlib' => :executable
  depends_on 'zstd' => :executable

  autotools_configure_options '--enable-bash-completion \
    --disable-manual \
    --disable-apidoc \
    --disable-static'
end
