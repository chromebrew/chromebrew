require 'buildsystems/pip'

class Py3_oci < Pip
  description 'Oracle Cloud Infrastructure Python SDK'
  homepage 'https://oracle-cloud-infrastructure-python-sdk.readthedocs.io/'
  version "2.195.1-#{CREW_PY_VER}"
  license 'UPL-1.0 or Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3af09e0abb13638b0de401754034f9a9fc899fcbe5171d7d5b4d6489379833a4',
     armv7l: '3af09e0abb13638b0de401754034f9a9fc899fcbe5171d7d5b4d6489379833a4',
       i686: 'c8298de8f35e5217905756160032f2c6e26231c1c50408151a61afc477e4dae9',
     x86_64: '27a934952e6bfaaf3e08c017a9ff5087fedb517d5fe2f132c16e959effe69e12'
  })

  depends_on 'py3_certifi'
  depends_on 'py3_configparser'
  depends_on 'py3_cryptography'
  depends_on 'py3_pyopenssl'
  depends_on 'py3_python_dateutil'
  depends_on 'py3_pytz'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end
