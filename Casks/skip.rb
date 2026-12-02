cask "skip" do
  os macos: "macos", linux: "linux"

  version "1.9.24"
  sha256 arm:          "a58b3c97e6f952b35ee3316d6f0c9e8d4253e1ad646ca635d3fba7b65b95e83f",
         x86_64:       "a58b3c97e6f952b35ee3316d6f0c9e8d4253e1ad646ca635d3fba7b65b95e83f",
         arm64_linux:  "e40e1fb3bbfdfa333213ca5327bc10679f7313d0243d66e4373c29063821cda3",
         x86_64_linux: "e40e1fb3bbfdfa333213ca5327bc10679f7313d0243d66e4373c29063821cda3"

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
