require 'buildsystems/pip'

class Py3_numpy < Pip
  description 'NumPy is the fundamental package for array computing with Python.'
  homepage 'https://numpy.org/'
  version "2.6.0-#{CREW_PY_VER}"
  license 'BSD'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f7e1766701360c386e381c5a8a4ed73137f6d7029a14936c23bad70450820aaf',
     armv7l: 'f7e1766701360c386e381c5a8a4ed73137f6d7029a14936c23bad70450820aaf',
       i686: '8d54c8786eb0ed29711b69dce0c0f873ac86a01e9c3291936da165cb63bb257c',
     x86_64: 'cc044f109c4636ab13e0a31d0f4744ff73457b13cbee3d5a6beae91f6aa0e3b0'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'lapack' => :library
  depends_on 'py3_cython' => :build
  depends_on 'py3_setuptools' => :build
  depends_on 'python3' => :logical
  depends_on 'zlib' => :library

  no_source_build
end
