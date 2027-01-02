require 'buildsystems/autotools'

class Sluice < Autotools
  description 'Sluice is a program that reads input on stdin and outputs on stdout at a specified data rate.'
  homepage 'https://github.com/ColinIanKing/sluice'
  version '0.03.02'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/ColinIanKing/sluice.git'
  git_hashtag "V#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '05a1a59b25ec2d9a5c82f220cdd0830714216166c74ef72b0863c476e0e05904',
     armv7l: '05a1a59b25ec2d9a5c82f220cdd0830714216166c74ef72b0863c476e0e05904',
       i686: '30ec753783d56f1586b974cb4bbbf45eb9c56da25ca7863ac3d4b3a88a8fc090',
     x86_64: '95ace1a4375dd406c753b5cc748536dab15f35e4ac392210b19ba6ea28424c37'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  print_source_bashrc

  def self.patch
    system "sed -i 's,/usr,#{CREW_PREFIX},g' Makefile"
  end

  def self.build
    File.write '10-sluice', <<~EOF
      #!/bin/bash
      source #{CREW_PREFIX}/share/bash-completion/completions/sluice
    EOF
  end

  autotools_skip_configure

  autotools_install_extras do
    FileUtils.install '10-sluice', "#{CREW_DEST_PREFIX}/etc/env.d/10-sluice", mode: 0o644
  end
end
