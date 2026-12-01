{
  addDriverRunpath,
  glfw3-minecraft,
  kdePackages,
  lib,
  libGL,
  libusb1,
  openal,
  pciutils,
  pipewire,
  prismlauncher-unwrapped,
  stdenv,
  symlinkJoin,
  udev,
  vulkan-loader,
  wayland,

  additionalLibs ? [ ],
  additionalPrograms ? [ ],
  jdk,
}:

symlinkJoin {
  pname = "prismlauncher";
  inherit (prismlauncher-unwrapped) version;

  paths = [ prismlauncher-unwrapped ];

  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];

  buildInputs = with kdePackages; [
    qtbase
    qtimageformats
    qtsvg
    qtwayland
  ];

  postBuild = ''
    wrapQtAppsHook
  '';

  qtWrapperArgs =
    let
      runtimeLibs = [
        (lib.getLib stdenv.cc.cc)
        ## native versions
        glfw3-minecraft
        openal

        ## openal
        # alsa-lib
        # libjack2
        # libpulseaudio
        pipewire

        ## glfw
        libGL
        wayland
        # libdecor
        # libxkbcommon

        udev # oshi
        libusb1 # controller support

        vulkan-loader # VulkanMod's lwjgl
      ]
      # ++ lib.optional gamemodeSupport gamemode.lib
      ++ additionalLibs;

      runtimePrograms = [
        pciutils # need lspci
        jdk
      ]
      ++ additionalPrograms;

    in
    [
      # "--set NIX_LAUNCHER_WRAPPER ${placeholder "out"}/bin/prismlauncher"
      # "--prefix PRISMLAUNCHER_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
    ];

  meta = {
    inherit (prismlauncher-unwrapped.meta)
      description
      longDescription
      homepage
      changelog
      license
      maintainers
      mainProgram
      ;
    identifiers = { inherit (prismlauncher-unwrapped.meta.identifiers) cpeParts; };
    platforms = [ "x86_64-linux" ];
  };
}
