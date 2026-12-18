require 'package'

class Libmediainfo < Package
  description 'MediaInfo is a convenient unified display of the most relevant technical and tag data for video and audio files.'
  homepage 'https://mediaarea.net/en/MediaInfo'
  version '26.12'
  license 'BSD-2'
  compatibility 'all'
  source_url "https://mediaarea.net/download/binary/libmediainfo0/#{version}/MediaInfo_DLL_#{version}_GNU_FromSource.tar.xz"
  source_sha256 '5c687c2d420b3cfd3d422abb1d4931205d1e5f993812035f3b81ee422b79e697'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '58a1a72ada99481f5ca29140423e399cd2bcfa09cdea301c5108580d2500383f',
     armv7l: '58a1a72ada99481f5ca29140423e399cd2bcfa09cdea301c5108580d2500383f',
       i686: '7f6e3d6f0d794e779f822fff4cd0f4f7fef1084b801794a606fbe7c15cb12d74',
     x86_64: '3960854a852bd9a2881695b5133419093f8602799fdcf9d6f774a627d4698f0a'
  })

  depends_on 'brotli' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'zlib' => :library

  def self.patch
    # Fix /usr/bin/file: No such file or directory
    system 'filefix'
  end

  def self.build
    system "./SO_Compile.sh #{CREW_CONFIGURE_OPTIONS}"
  end

  def self.install
    Dir.chdir 'MediaInfoLib/Project/GNU/Library' do
      system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
    end
  end
end
