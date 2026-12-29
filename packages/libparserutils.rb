require 'package'

class Libparserutils < Package
  description 'Library for building efficient parsers, written in C'
  homepage 'https://www.netsurf-browser.org'
  version '0.2.6'
  license 'MIT'
  compatibility 'all'
  source_url "https://download.netsurf-browser.org/libs/releases/libparserutils-#{version}-src.tar.gz"
  source_sha256 '8882a893ed9c330e9c50fc9506b0acd79c261cde30a0a060f26643c5505e83da'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bee8015740961f6f2f4b89781a3e11993dcf65d3c10a0a315a34bb3b20bf1ceb',
     armv7l: 'bee8015740961f6f2f4b89781a3e11993dcf65d3c10a0a315a34bb3b20bf1ceb',
       i686: '011440f2b63f2b863e5917f68bf6a4a328fb7cea9ded6a27e5802fcbc6c2e48e',
     x86_64: '6e80717428aaa2639654c674904b4c7026929ac689824d6e9e3711dce32fdfb7'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'netsurf_buildsystem' => :build

  @env = {
    'PREFIX' => CREW_PREFIX,
    'LIBDIR' => "lib#{CREW_LIB_SUFFIX}",
    'DESTDIR' => CREW_DEST_DIR,
    'COMPONENT_TYPE' => 'lib-shared'
  }

  def self.build
    system @env, 'make'
  end

  def self.install
    system @env, 'make install'
  end
end
