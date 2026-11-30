require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.12'
  license 'BSD'
  compatibility 'all'
  source_url "https://github.com/westes/flex/releases/download/v#{version}/flex-#{version}.tar.gz"
  source_sha256 '4a9de7f658d6e6c07cc6d309a6bb99395db0d1980a03ff05255126c070142c99'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e84f8e12d3012ef14cfe21cd95a56bd425767f288bf44778f5bc6ebcc31194ca',
     armv7l: 'e84f8e12d3012ef14cfe21cd95a56bd425767f288bf44778f5bc6ebcc31194ca',
       i686: 'dac0cadcf34ecd7a183fbb019a6db449b586a566ced028f50ec277fe7763db26',
     x86_64: 'ee9af05eb7df41239a95a2942216e01ea8c85576a8a5896b2fb340e5c7ad734f'
  })

  depends_on 'bison' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'm4' => :build

  autotools_configure_options '--with-pic --disable-static --enable-shared'

  def self.patch
    downloader 'https://gitlab.archlinux.org/archlinux/packaging/packages/flex/-/raw/main/flex-pie.patch?ref_type=heads&inline=false',
               '20f3cce6b0ea6ab67a902a46b89c292b959994dedcbe6ee5d187f9bba1408b0e', 'flex-pie.patch'
    system 'patch -p1 -i flex-pie.patch'
    system 'autoreconf -fiv'
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
    FileUtils.ln_s "#{CREW_PREFIX}/bin/flex", "#{CREW_DEST_PREFIX}/bin/lex"
  end
end
