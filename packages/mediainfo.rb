require 'package'

class Mediainfo < Package
  description 'MediaInfo is a convenient unified display of the most relevant technical and tag data for video and audio files.'
  homepage 'https://mediaarea.net/en/MediaInfo'
  version '26.12'
  license 'BSD-2'
  compatibility 'all'
  source_url "https://mediaarea.net/download/binary/mediainfo/#{version}/MediaInfo_CLI_#{version}_GNU_FromSource.tar.xz"
  source_sha256 '3bfb29ff2be1a3eda7613136e0b1224545b6086372c9b84ec9aa30d3e0a02416'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4fe3bace2d058280e3a047c18076427a5a61e832f0a44267fc7b29fd8ca7b15d',
     armv7l: '4fe3bace2d058280e3a047c18076427a5a61e832f0a44267fc7b29fd8ca7b15d',
       i686: '15804f2e1db96df20ad9f721905f871aa4a9160dbeaa189bc1a1327e2ce11ed4',
     x86_64: '92d78c8dd4be7dd8aacb1c43ad3d9c0d7e71a4ea5bf1914f408e53b57bc3600f'
  })

  depends_on 'brotli' => :executable
  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'zlib' => :executable

  def self.patch
    # Fix /usr/bin/file: No such file or directory
    system 'filefix'
  end

  def self.build
    system "./CLI_Compile.sh #{CREW_CONFIGURE_OPTIONS}"
  end

  def self.install
    Dir.chdir 'MediaInfo/Project/GNU/CLI' do
      system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
    end
  end
end
