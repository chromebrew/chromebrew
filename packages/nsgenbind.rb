require 'buildsystems/autotools'

class Nsgenbind < Autotools
  description 'Tool to generate javascript to dom bindings from w3c webid files'
  homepage 'https://www.netsurf-browser.org'
  version '0.10'
  license 'MIT'
  compatibility 'all'
  source_url "https://download.netsurf-browser.org/libs/releases/nsgenbind-#{version}-src.tar.gz"
  source_sha256 'b974251aaf8a6e8a46763084accfec09a6f2da703bd3296f66e312019343d9dc'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2472007758e0df3b72036c417428f1e0288045c686ca414eaf61be1b4b8dd90d',
     armv7l: '2472007758e0df3b72036c417428f1e0288045c686ca414eaf61be1b4b8dd90d',
       i686: '2410a11d85684684e1c656264191c0c5b756b0da5fbbb87417346a06a08c9021',
     x86_64: '4983e9029711187ba1fb0a918a4e5ced47e9b7e7532599aef4f0ba7e5be69258'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'netsurf_buildsystem' => :build

  autotools_skip_configure
  autotools_make_options "PREFIX=#{CREW_PREFIX} FLEX=flex BISON=bison"
  autotools_install_options "PREFIX=#{CREW_PREFIX} FLEX=flex BISON=bison"
end
