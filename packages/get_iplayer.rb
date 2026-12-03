require 'package'

class Get_iplayer < Package
  description 'A utility for downloading TV and radio programmes from BBC iPlayer'
  homepage 'https://github.com/get-iplayer/get_iplayer'
  version "3.37-#{CREW_PERL_VER}"
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/get-iplayer/get_iplayer.git'
  git_hashtag "v#{version.split('-')[0]}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3b661a0cbd94d2aeee82f0f22761623752169b03c99f8dac6c51999d00e3bae5',
     armv7l: '3b661a0cbd94d2aeee82f0f22761623752169b03c99f8dac6c51999d00e3bae5',
     x86_64: '57c741c0e8850886bacfa98e95cc21b951771c3b4f32303ff870ffe7b85a2af2'
  })

  depends_on 'atomicparsley' => :build
  depends_on 'ffmpeg' => :executable
  depends_on 'libxml2' => :build
  depends_on 'perl' => :logical
  depends_on 'perl_app_cpanminus' => :build
  depends_on 'perl_io_socket_ssl' => :executable
  depends_on 'perl_lwp_protocol_https' => :executable
  depends_on 'zlib' => :build

  def self.install
    FileUtils.install 'get_iplayer', "#{CREW_DEST_PREFIX}/bin/", mode: 0o755
  end

  def self.postinstall
    @cpan_deps = ['LWP', 'XML::LibXML', 'Mojolicious', 'CGI']
    @cpan_deps.each do |dep|
      system "cpanm #{dep} --force"
    end
  end

  def self.postremove
    @cpan_deps = ['LWP', 'XML::LibXML', 'Mojolicious', 'CGI']
    @cpan_deps.each do |dep|
      system "cpanm --uninstall #{dep}"
    end
  end
end
