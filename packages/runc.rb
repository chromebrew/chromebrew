require 'package'

class Runc < Package
  description 'CLI tool for managing OCI compliant containers'
  homepage 'https://github.com/opencontainers/runc'
  version '1.6.1'
  license 'Apache'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/opencontainers/runc.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '08652a47925a98f1a0b4ce67d2e1b4acd53c2f996f21d355242b0de5f7c0ad56',
     armv7l: '08652a47925a98f1a0b4ce67d2e1b4acd53c2f996f21d355242b0de5f7c0ad56',
     x86_64: 'f5c352a6ab2ca2e48a13cb300ed4df51feebbaebfdccefb1bd2dcb4fa66c339e'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build
  depends_on 'go_md2man' => :build
  depends_on 'libseccomp' => :build

  print_source_bashrc

  def self.build
    system 'go build'
    system 'man/md2man-all.sh'
  end

  def self.install
    FileUtils.install 'runc', "#{CREW_DEST_PREFIX}/bin/runc", mode: 0o755
    FileUtils.install 'contrib/completions/bash/runc',
                      "#{CREW_DEST_PREFIX}/etc/bash.d/10-runc", mode: 0o644
    FileUtils.install Dir['man/man8/*.8'], "#{CREW_DEST_MAN_PREFIX}/man8/", mode: 0o644
  end
end
