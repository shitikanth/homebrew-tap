cask "xh" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.26.4"
  sha256 arm:          "1547ec794126a1a81f17eeb3210026a4f01c31c1605cd180b0c6964568869d68",
         intel:        "633979708bda3379a0947c222effa39308bae0f0bb6815579c7b4ffdc5929531",
         arm64_linux:  "e6f00c36412c53e41d066a334751b62ff74a63801ca0afa451423d52e4e2dd01",
         x86_64_linux: "9c5a7e80b07585c74a4447f6729946c14cabcc23acdcf7106ca305e812b56bc9"

  url "https://github.com/ducaale/xh/releases/download/v#{version}/xh-v#{version}-#{arch}-#{os}.tar.gz"
  name "xh"
  desc "Friendly and fast tool for sending HTTP requests"
  homepage "https://github.com/ducaale/xh"

  binary "xh-v#{version}-#{arch}-#{os}/xh"
  manpage "xh-v#{version}-#{arch}-#{os}/doc/xh.1"
  bash_completion "xh-v#{version}-#{arch}-#{os}/completions/xh.bash"
  zsh_completion "xh-v#{version}-#{arch}-#{os}/completions/_xh"
  fish_completion "xh-v#{version}-#{arch}-#{os}/completions/xh.fish"
end
