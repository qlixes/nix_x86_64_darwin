{ ... }:

{
  nix.settings = {
    cores = 2;    # Mengisi NIX_BUILD_CORES=2 untuk tiap derivation (0 = semua core)
    max-jobs = 1; # Jumlah derivation yang di-build paralel sekaligus
  };
}
