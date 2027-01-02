require 'buildsystems/pip'

class Py3_json2xml < Pip
  description 'json to xml converter'
  homepage 'https://json2xml.readthedocs.io/'
  version "8.1.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '204d67ab403db40a8920b2dcaba114d289b63d387b48f1a5a0bdf48c9104652a',
     armv7l: '204d67ab403db40a8920b2dcaba114d289b63d387b48f1a5a0bdf48c9104652a',
       i686: 'bebb44af0b0d92916b9fd2572b0347a3e0e58ede191e99eaceab5bf66ea55195',
     x86_64: 'bb29bffb5dd93af9fa13755343654b19b54b6462aa787accdae58ee6190f5ce9'
  })

  depends_on 'py3_dicttoxml'
  depends_on 'py3_requests'
  depends_on 'py3_xmltodict'
  depends_on 'python3' => :logical

  no_source_build
end
