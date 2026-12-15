require 'package'

class Unrar < Package
  description 'UnRAR is a powerful archive extractor.'
  homepage 'https://www.rarlab.com/'
  version '7.3.3'
  license 'unRAR'
  compatibility 'all'
  source_url "https://www.rarlab.com/rar/unrarsrc-#{version}.tar.gz"
  source_sha256 'd4221a218c58be33154e0aba4249b6f5eb022e9f72fa7ba3d61906f63be8c970'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6058c8f0fc5c55601da13d444feafd85ed6cfebba660191e196b035fb4fcb9d7',
     armv7l: '6058c8f0fc5c55601da13d444feafd85ed6cfebba660191e196b035fb4fcb9d7',
       i686: 'af64c73773ab19d087c57d5ab5ea7f6db222bf7d17f32a4500c06ace88aa2785',
     x86_64: 'be47f4655b8a3e7fc457c8207f33ebb6423360a8f33aa0af01525776242fde15'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    # force to compile in sequential since unrar Makefile doesn't work in parallel
    system "CPPFLAGS='-fPIC' make -j1 all"
    system "CPPFLAGS='-fPIC' make -j1 lib"
  end

  def self.install
    system 'make', "PREFIX=#{CREW_PREFIX}", "DESTDIR=#{CREW_DEST_PREFIX}", 'install'
  end
end
