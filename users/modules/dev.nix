{ config, pkgs, lib, inputs, ... }:
let
  evans = pkgs.buildGoModule rec {
    pname = "evans";
    version = "0.10.9";

    src = inputs.evans.outPath;

    vendorHash =
      "sha256-HcD7MnUBPevGDckiWitIcp0z97FJmW3D0f9SySdouq8="; # lib.fakeSha256

    subPackages = [ "." ];
  };
  #docker-sbx = pkgs.callPackage ../../pkgs/docker-sbx/package.nix { };
in {
  home.packages = with pkgs;
    [
      claude-code
      #docker-sbx
      just
      # docker
      docker-compose

      # proto + grpc
      evans
      protobuf

      gnumake42

      # kubernetes
      kubectl
      kustomize
      k9s
      skaffold
      istioctl

      # infra
      terraform
      tflint
      terrascan
      terraform-docs

      sops

      # go
      go

      lcov
      gettext
      # java
      jdk
      maven
      nixd

      openscad-unstable
      openscad-lsp

      kotlin
      ktlint

      nodejs

      postgresql

      yarn

      vegeta

      zola
    ] ++ lib.optionals pkgs.stdenv.isLinux [ jetbrains-toolbox libtree ];
}
