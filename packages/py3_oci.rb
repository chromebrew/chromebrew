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
    aarch64: 'db37822f36f25a79a31d4df7ff89ff4363fe963cc29d03a00f031d5d37d8fc8a',
     armv7l: 'db37822f36f25a79a31d4df7ff89ff4363fe963cc29d03a00f031d5d37d8fc8a',
       i686: '4020f441b21278b14aeeaa02d3ae88444d3e22657e7e33b0f2edb14710588e6b',
     x86_64: 'e7a6151afbf0707e23d9dd250aff5d9482d8959657a5a9726347063f9c39c46f'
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
