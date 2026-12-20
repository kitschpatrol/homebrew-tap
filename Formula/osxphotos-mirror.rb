# Source: https://github.com/rhettbull/homebrew-osxphotos/blob/HEAD/Formula/osxphotos.rb
class OsxphotosMirror < Formula
  include Language::Python::Virtualenv

  desc "Export photos from Apple Photos app and query the Photos database"
  homepage "https://github.com/RhetTbull/osxphotos"
  url "https://files.pythonhosted.org/packages/84/fb/b78c556b871c39dc7f4602f8642af4773352629522c66a514d5b6f62a783/osxphotos-0.78.3.tar.gz"
  sha256 "26d44e383b6755950b1854a5cac528c71937f340e8e779c740d4bd78d9782026"
  license "MIT"

  livecheck do
    skip "Updated from the upstream tap by scripts/sync-mirrors.ts"
  end

  depends_on :macos
  depends_on "python@3.13"

  conflicts_with "rhettbull/osxphotos/osxphotos", because: "both install osxphotos binaries"

  # Rust extensions from PyPI wheels (e.g. whenever, tibs) are dylibs with
  # @rpath install names and too little Mach-O header padding for Homebrew
  # to rewrite them to absolute paths. Python loads extensions by path, so
  # the install name doesn't matter; keep it as-is. Requires Homebrew >= 4.6.18.
  preserve_rpath

  def install
    virtualenv_create(libexec, "python3")
    system libexec/"bin/python", "-m", "pip", "install", "--upgrade", "pip", "setuptools", "wheel"
    system libexec/"bin/python", "-m", "pip", "install", buildpath.to_s

    # osxphotos bundles libdisclaim for each architecture but loads it only when
    # running from a PyInstaller or pyapp bundle, never from this virtualenv.
    # Drop the non-native copy so the keg holds no foreign-architecture binaries.
    libexec.glob("lib/python*/site-packages/osxphotos/lib/libdisclaim_*.dylib").each do |dylib|
      rm dylib if dylib.basename.to_s != "libdisclaim_#{Hardware::CPU.arch}.dylib"
    end

    bin.install_symlink libexec/"bin/osxphotos"
  end

  test do
    # Importing osxphotos compiles an AppleScript (through photoscript), which aborts inside
    # the `brew test` sandbox because the sandbox blocks the macOS services AppleScript needs.
    # Check the installed version and that the compiled dependencies load instead.
    python = libexec/"bin/python"
    version_script = "import importlib.metadata as m; print(m.version('osxphotos'))"
    assert_equal version.to_s, pipe_output(python, version_script, 0).chomp
    pipe_output(python, "import AVFoundation, Photos, psutil, whenever, yaml", 0)
  end
end
