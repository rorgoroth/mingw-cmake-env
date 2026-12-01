ExternalProject_Add(
  openssl
  URL https://github.com/openssl/openssl/releases/download/openssl-4.1.1/openssl-4.1.1.tar.gz
  URL_HASH SHA256=cb6a1080edd2f71fd0cf785d57df479fe67998aa166151f407cb50e50db8fc62
  DOWNLOAD_EXTRACT_TIMESTAMP 1
  UPDATE_COMMAND ""
  CONFIGURE_COMMAND
    ${CMAKE_COMMAND} -E make_directory <BINARY_DIR>/apps/include
  COMMAND
    ${EXEC} <SOURCE_DIR>/Configure mingw64
    AR=x86_64-w64-mingw32-ar
    RANLIB=x86_64-w64-mingw32-ranlib
    RC=x86_64-w64-mingw32-windres
    --prefix=${MINGW_INSTALL_PREFIX}
    --libdir=lib
    --release
    no-apps
    no-autoload-config
    no-docs
    no-legacy
    no-module
    no-shared
    no-tests
    threads
  BUILD_COMMAND ${MAKE} build_sw
  INSTALL_COMMAND ${MAKE} install_sw
  LOG_DOWNLOAD 1
  LOG_UPDATE 1
  LOG_CONFIGURE 1
  LOG_BUILD 1
  LOG_INSTALL 1)
