require 'buildsystems/meson'

class Desktop_file_utils < Meson
  description 'contains a few command line utilities for working with desktop entries'
  homepage 'https://www.freedesktop.org/wiki/Software/desktop-file-utils/'
  version '0.29'
  license 'GPL-2+'
  compatibility 'all'
  source_url "https://www.freedesktop.org/software/desktop-file-utils/releases/desktop-file-utils-#{version}.tar.xz"
  source_sha256 '661f225be4c667abc4962f075717db4252b63c84480f6d37b26050d029da8fa0'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'eb16bcad77d7495ed0f9ca3499e34e210d9072f508de1bdda33a307cd761d8fc',
     armv7l: 'eb16bcad77d7495ed0f9ca3499e34e210d9072f508de1bdda33a307cd761d8fc',
       i686: 'd0e8e286110250fba20f0003ed0bf0a7d72a81420f25a2433176a7f8d4e631cf',
     x86_64: 'bcfd0e475158b5f560fe72a76dc9968396883b172d5e2cf7b8e28edbdd49e05d'
  })

  depends_on 'glib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
end
