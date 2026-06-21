{
  lib,
  rustPlatform,
  pkg-config,
  openssl,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage rec {
  pname = "guitar";
  version = "1.0.3";
  doCheck = false;

  cargoHash = "sha256-SiK00SgoGtx6YkL2jpNDX6U9ovyiLeNYuAg8hb0utb4=";

  src = fetchFromGitHub {
    owner = "asinglebit";
    repo = "guitar";
    rev = "v${version}";
    hash = "sha256-nt8/QZJFaWA0+IwKIvt2tu6P3hPjPswCiwX1p3r1dVQ=";
  };

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];

  meta = {
    description = "Terminal based git interface";
    license = lib.licenses.gpl3;
  };
}
