require 'buildsystems/cmake'

class Proj < CMake
  description 'PROJ is a generic coordinate transformation software that transforms geospatial coordinates from one coordinate reference system (CRS) to another.'
  homepage 'https://proj.org'
  version '9.9.1'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://download.osgeo.org/proj/proj-#{version}.tar.gz"
  source_sha256 '26b62002f5ab5c8b0ea77172b7dcff32e01a69b080e473f3a3b8bf2de5e23fc6'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8c44b67a10c159aa07ccde9129d0f2191372faa513b33a564a4123e8dda30803',
     armv7l: '8c44b67a10c159aa07ccde9129d0f2191372faa513b33a564a4123e8dda30803',
     x86_64: 'ddb114294aba8a714c8922667b24f4fc87c8fe35bcd1546d1de723c92bdb6cfd'
  })

  depends_on 'curl' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libtiff' => :library
  depends_on 'sqlite' => :library
end
