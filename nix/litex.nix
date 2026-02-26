{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, packaging
, requests
, pyserial
}:

buildPythonPackage rec {
  pname = "litex";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "enjoy-digital";
    repo = "litex";
    rev = version;
    hash = "sha256-KtIKB6FAqVKjZXLNG9uV8QjLJqDI3qT2x0XXnE+3aRs=";
  };

  propagatedBuildInputs = [ migen packaging requests pyserial ];

  pythonImportsCheck = [ "litex" ];

  # Tests are broken due to misimporting migen?
  doCheck = false;
}
