cask "skip" do
  os macos: "macos", linux: "linux"

  version "1.9.26"
  sha256 arm:          "c83efa4ce60979f2fe4bf5e339c694081c0da5839d6b951fb73fc4132dfebfec",
         x86_64:       "c83efa4ce60979f2fe4bf5e339c694081c0da5839d6b951fb73fc4132dfebfec",
         arm64_linux:  "1aa0e86f671f667fa808f3394b452a1edaa9cba39c46f259b0b1a9e51fac567b",
         x86_64_linux: "1aa0e86f671f667fa808f3394b452a1edaa9cba39c46f259b0b1a9e51fac567b"

  url "https://github.com/skiptools/skip/releases/download/#{version}/skip-#{os}.zip"
  name "Skip"
  desc "Tool for creating and building universal swift apps"
  homepage "https://skip.dev"

  depends_on formula: "swiftly"
  depends_on formula: "openjdk"
  depends_on formula: "gradle"
  depends_on cask: "android-commandlinetools"

  binary "skip.artifactbundle/bin/skip"

  postflight_steps do
    # awaiting https://github.com/swiftlang/swiftly/pull/503
    on_macos do
      run "opt/swiftly/bin/swiftly",
          base:           :homebrew_prefix,
          args:           ["init", "--assume-yes", "--no-modify-profile", "--skip-install"],
          # swiftly init creates ~/.swiftly, ~/.swiftly/bin and the toolchains
          # dir; declare ~/Library/Developer so it can create Toolchains inside
          # it even when the Developer dir does not exist yet
          writable_paths: [".swiftly", "Library/Developer"],
          writable_base:  :home
    end
    run "skip.artifactbundle/bin/skip",
        base: :staged_path,
        args: ["welcome", "--first-run"]
  end
end
