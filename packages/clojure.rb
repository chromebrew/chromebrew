require 'package'

class Clojure < Package
  description 'Clojure is a robust, practical, and fast programming language with a set of useful features that together form a simple, coherent, and powerful tool.'
  homepage 'https://clojure.org/'
  version '1.12.8'
  license 'EPL-1.0, Apache-2.0 and BSD'
  compatibility 'all'
  source_url 'https://github.com/clojure/clojure.git'
  git_hashtag "clojure-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cae5df6671c3ef1005e152877bd29aeaad34f9cd4d4c7d937a006da4c75238b3',
     armv7l: 'cae5df6671c3ef1005e152877bd29aeaad34f9cd4d4c7d937a006da4c75238b3',
       i686: '21d36bfb8e92ac8289a36e90a99306fcfcc2d131e14ad48b2c72d8bd06016181',
     x86_64: 'cdd9c7c06fc575e860280d4e96a99d015a832d6322ab66791ca530b6f2e1874d'
  })

  depends_on 'ant' => :build
  depends_on 'maven' => :build
  depends_on 'openjdk17' # R
  depends_on 'rlwrap' # R

  def self.build
    ENV['JAVA_HOME'] = CREW_PREFIX
    File.write 'clojure.sh', <<~EOF
      #!/bin/bash
      java -jar #{CREW_PREFIX}/share/clojure/clojure.jar "$@"
    EOF
    system './antsetup.sh'
    system 'ant local'
  end

  def self.install
    FileUtils.install 'clojure.sh', "#{CREW_DEST_PREFIX}/bin/clojure", mode: 0o755
    FileUtils.install 'clojure.jar', "#{CREW_DEST_PREFIX}/share/clojure/clojure.jar", mode: 0o644
  end
end
