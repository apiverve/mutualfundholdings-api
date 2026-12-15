# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_mutualfundholdings"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Mutual Fund Holdings API - Ruby Client"
  spec.description   = "Mutual Fund Holdings returns the portfolio a mutual fund reported to the SEC on Form N-PORT: net assets, every position with its value, weight, CUSIP, ISIN, quantity and asset type, coupon and maturity for bonds, plus asset and country allocation and top-10 concentration. Look up by any share class ticker or the SEC series id."
  spec.homepage      = "https://apiverve.com/marketplace/mutualfundholdings?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/mutualfundholdings-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/mutualfundholdings"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
