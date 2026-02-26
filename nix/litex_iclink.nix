{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "liteiclink";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "enjoy-digital";
    repo = "liteiclink";
    rev = version;
    hash = "sha256-hniCGn4+akpEEFcK84H4pxwX8M+Ku/O7MDK8L670aSs=";
  };

  # VexRiscV CPU is needed.
  nativeCheckInputs = [ migen litex ];

  pythonImportsCheck = [ "liteiclink" ];

  doCheck = false;
}
