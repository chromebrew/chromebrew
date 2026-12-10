require 'buildsystems/cmake'

class Re2 < CMake
  description 'RE2 is a fast, safe, thread-friendly alternative to backtracking regular expression engines like those used in PCRE, Perl, and Python.'
  homepage 'https://github.com/google/re2/'
  version '2026-12-08'
  license 'BSD'
  compatibility 'all'
  source_url "https://github.com/google/re2/archive/#{version}.tar.gz"
  source_sha256 'd1f900f69d85bf46f5c3245b447d19f1830cc0d965bc8a5554545489d5244e0e'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd20b3e3429cea4384ec5d83a8299733cf2e1c91cb6420aa91eda76b6a7b64e56',
     armv7l: 'd20b3e3429cea4384ec5d83a8299733cf2e1c91cb6420aa91eda76b6a7b64e56',
       i686: 'b9ad0d63109fbe65ecf4319ab922fe318813f4d97725512f2528f7bfdb4a3a50',
     x86_64: '99258d5ac01584ae06b11853823cf296e1f11dd421321beb538e7f91e5f0b6f1'
  })

  depends_on 'abseil_cpp' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  cmake_options '-DBUILD_SHARED_LIBS=ON'
end
