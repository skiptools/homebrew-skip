cask "skip" do
  os macos: "macos", linux: "linux"

  version "1.9.25"
  sha256 arm:          "14b12aecaa87f6ea47cd8e66601a73310b834839fb57e9ae075ccef347ac17aa",
         x86_64:       "14b12aecaa87f6ea47cd8e66601a73310b834839fb57e9ae075ccef347ac17aa",
         arm64_linux:  "4527f75882f238ea30670a120a8b993423a20b3c9b15a05b6d01e87cbac6a683",
         x86_64_linux: "4527f75882f238ea30670a120a8b993423a20b3c9b15a05b6d01e87cbac6a683"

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
