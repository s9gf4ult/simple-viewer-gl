{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  libGL,
  glfw,
  freetype,
  libpng,
  libjpeg,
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

  # version = "3.2.4";

  # src = fetchFromGitHub {
  #   owner = "reybits";
  #   repo = "simple-viewer-gl";
  #   rev = "v${version}";
  #   hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # Будет заменен после первой попытки сборки
  # };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    libGL
    glfw
    freetype
    libpng
    libjpeg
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

  # # Переопределяем installPhase на случай, если в CMakeLists.txt нет цели 'install'
  # installPhase = ''
  #   runHook preInstall

  #   # CMake по умолчанию собирает бинарник в папке build, которая становится текущей
  #   install -Dm755 sviewgl $out/bin/sviewgl

  #   # Исходники с метаданными остаются на директорию выше
  #   if [ -f ../sviewgl.desktop ]; then
  #     install -Dm644 ../sviewgl.desktop -t $out/share/applications/
  #   fi

  #   runHook postInstall
  # '';

  meta = with lib; {
    description = "Simple and tiny image viewer based on OpenGL";
    homepage = "https://github.com/reybits/simple-viewer-gl";
    license = licenses.gpl2Only;
    platforms = platforms.linux ++ platforms.darwin;
    mainProgram = "sviewgl";
  };
}
