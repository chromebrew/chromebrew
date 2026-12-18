require 'package'

class Mediainfo_gui < Package
  description 'MediaInfo is a convenient unified display of the most relevant technical and tag data for video and audio files.'
  homepage 'https://mediaarea.net/en/MediaInfo'
  version '26.12'
  license 'BSD-2'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://mediaarea.net/download/binary/mediainfo-gui/#{version}/MediaInfo_GUI_#{version}_GNU_FromSource.tar.xz"
  source_sha256 'b8a73081eebd01a36c4742da259f9c8ba8d0c8e89420726647b7ecd09e91dcde'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6144cbfa8415c8db8cdde87f3497908f1bb16ca8c438c7e65d87261ab277d206',
     armv7l: '6144cbfa8415c8db8cdde87f3497908f1bb16ca8c438c7e65d87261ab277d206',
     x86_64: '576211fbbd98460ae1d8362802b091d767f51f2e20417bf2438315d6843d2b40'
  })

  depends_on 'at_spi2_core' => :executable
  depends_on 'brotli' => :executable
  depends_on 'cairo' => :executable
  depends_on 'gcc_lib' => :executable
  depends_on 'gdk_pixbuf' => :executable
  depends_on 'glib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'gtk3' => :executable
  depends_on 'harfbuzz' => :executable
  depends_on 'libjpeg_turbo' => :executable
  depends_on 'libsm' => :executable
  depends_on 'libtiff' => :executable
  depends_on 'libx11' => :executable
  depends_on 'libxxf86vm' => :executable
  depends_on 'pango' => :executable
  depends_on 'wxwidgets' => :executable
  depends_on 'zlib' => :executable

  gnome

  def self.patch
    # Fix /usr/bin/file: No such file or directory
    system 'filefix'
  end

  def self.build
    system "./GUI_Compile.sh #{CREW_CONFIGURE_OPTIONS}"
  end

  def self.install
    Dir.chdir 'MediaInfo/Project/GNU/GUI' do
      system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
    end
  end

  def self.postinstall
    ExitMessage.add "\nType 'mediainfo-gui' to get started.\n"
  end
end
