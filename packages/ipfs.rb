require 'package'
Package.load_package("#{__dir__}/kubo.rb")

class Ipfs < Package
  description Kubo.description
  homepage Kubo.homepage
  version Kubo.version
  license Kubo.license
  compatibility Kubo.compatibility

  is_fake

  depends_on 'kubo'
end
