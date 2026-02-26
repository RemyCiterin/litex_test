{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "liteeth";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "enjoy-digital";
    repo = "liteeth";
    rev = version;
    hash = "sha256-BMkMvp0LlBelkExVJhJO/3aB53Klkmg6rDe1INgz4vM=";
  };

  # VexRiscV CPU is needed.
  nativeCheckInputs = [ migen litex ];

  pythonImportsCheck = [ "liteeth" ];

  doCheck = false;
}
