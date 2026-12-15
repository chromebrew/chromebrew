require 'buildsystems/meson'

class Ndctl < Meson
  description 'Helper tools and libraries for managing the libnvdimm (non-volatile memory device) sub-system in the Linux kernel'
  homepage 'https://github.com/pmem/ndctl'
  version '86'
  license 'GPL-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/pmem/ndctl.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ad78fba6991899aa4421eb85ee87a1274c47bd85301b288bb3e8e240f720d3c1',
     armv7l: 'ad78fba6991899aa4421eb85ee87a1274c47bd85301b288bb3e8e240f720d3c1',
     x86_64: 'f3fcac38b66cf5adb6545a367f49a56907b52b5dff099f32ff6a3948049718d1'
  })

  depends_on 'bash_completion' => :build
  depends_on 'eudev' => :build
  depends_on 'iniparser' => :build
  depends_on 'json_c' => :build
  depends_on 'keyutils' => :build
  depends_on 'libkmod' => :build
  depends_on 'libtraceevent' => :build
  depends_on 'libtracefs' => :build
  depends_on 'ruby_asciidoctor' => :build
  depends_on 'xmlto' => :build

  print_source_bashrc

  meson_options '-Dsystemd=disabled'

  meson_build_extras do
    File.write '10-ndctl', <<~EOF
      #!/bin/bash
      source #{CREW_PREFIX}/share/bash-completion/completions/ndctl
    EOF
  end

  meson_install_extras do
    FileUtils.install '10-ndctl', "#{CREW_DEST_PREFIX}/etc/env.d/10-ndctl", mode: 0o644
  end
end
