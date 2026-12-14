require 'package'

class Xz_java < Package
  description 'A complete implementation of XZ data de/compression in pure Java.'
  homepage 'https://tukaani.org/xz/java.html'
  version '1.13'
  license 'public-domain'
  compatibility 'all'
  source_url "https://tukaani.org/xz/xz-java-#{version}.zip"
  source_sha256 '05e22101086ecb01acfa5a48ca039d2f5d7010c3d3750b7fc19d12166fda5f17'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '332d6a46a225cf02ee28d24ff872f025da581fb03a0ba6cfd53908ebce501af0',
     armv7l: '332d6a46a225cf02ee28d24ff872f025da581fb03a0ba6cfd53908ebce501af0',
       i686: '3e7b2f85a306d8f5b4304d9cf5d9c09a9539e8053c1bdd8435485faf8b43c87c',
     x86_64: '8c85efda1c8eb97b3bc0e45eef1f31604f4ecf13573f513d1f725c450b895f44'
  })

  depends_on 'ant' => :build
  depends_on 'openjdk17'

  def self.build
    ENV['JAVA_HOME'] = CREW_PREFIX
    system 'ant'
    File.write 'lzma-enc', <<~EOF
      #!/bin/bash
      java -jar #{CREW_PREFIX}/share/xz-java/LZMAEncDemo.jar "$@"
    EOF
    File.write 'lzma-dec', <<~EOF
      #!/bin/bash
      java -jar #{CREW_PREFIX}/share/xz-java/LZMADecDemo.jar "$@"
    EOF
    File.write 'xz-enc', <<~EOF
      #!/bin/bash
      java -jar #{CREW_PREFIX}/share/xz-java/XZEncDemo.jar "$@"
    EOF
    File.write 'xz-dec', <<~EOF
      #!/bin/bash
      java -jar #{CREW_PREFIX}/share/xz-java/XZDecDemo.jar "$@"
    EOF
  end

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/xz-java"
    FileUtils.cp_r 'build/jar/.', "#{CREW_DEST_PREFIX}/share/xz-java/"
    FileUtils.install %w[lzma-enc lzma-dec xz-enc xz-dec], "#{CREW_DEST_PREFIX}/bin", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add <<~EOM

      Use 'lzma-enc' or 'xz-enc' to encode/compress.
      Use 'lzma-dec' or 'xz-dec' to decode/decompress.
    EOM
  end
end
