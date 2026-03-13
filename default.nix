{
  lib,
  libX11,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  libGL,
  glfw,
  freetype,
  libpng,
  libjpeg,
  openjph,
  libtiff,
  giflib,
  lcms2,
  libwebp,
  libexif,
  imlib2,
  zlib,
  openexr,
  curl,
  version,
  src
}:

stdenv.mkDerivation rec {
  pname = "simple-viewer-gl";

  inherit version src;

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    libX11
    libGL
    glfw
    freetype
    libpng
    libjpeg
    openjph
    libtiff
    giflib
    lcms2
    libwebp
    libexif
    imlib2
    zlib
    openexr
    curl
  ];

  meta = with lib; {
    description = "Simple and tiny image viewer based on OpenGL";
    homepage = "https://github.com/reybits/simple-viewer-gl";
    license = licenses.gpl2Only;
    platforms = platforms.linux ++ platforms.darwin;
    mainProgram = "sviewgl";
  };
}
