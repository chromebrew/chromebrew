require 'package'

class Tika < Package
  description 'The Apache Tika™ toolkit detects and extracts metadata and text from over a thousand different file types (such as PPT, XLS, and PDF).'
  homepage 'https://tika.apache.org/'
  version '4.3.0'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://downloads.apache.org/tika/#{version}/tika-app-#{version}.zip"
  source_sha256 '274a0766f9ffc98e28d7e5fa0f2e4f8165d24b8bbd71ef3e8145bdb5974e980b'

  depends_on 'openjdk17' => :logical
  depends_on 'libx11' => :library
  depends_on 'libxext' => :library
  depends_on 'libxrender' => :library
  depends_on 'libxtst' => :library

  no_compile_needed

  def self.build
    File.write 'tika.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/tika
      java -jar tika-app-#{version}.jar "$@"
    EOF
  end

  def self.install
    FileUtils.install 'tika.sh', "#{CREW_DEST_PREFIX}/bin/tika", mode: 0o755
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/tika"
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/tika"
  end

  def self.postinstall
    ExitMessage.add "\nType 'tika' to get started.\n"
  end
end
