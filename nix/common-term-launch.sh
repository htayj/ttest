#!@bash@ -p
set -euo pipefail

for argument in "$@"; do
  case "$argument" in
    --) break ;;
    --autolith) echo 'common-term: --autolith is not supported by this wrapper' >&2; exit 2 ;;
  esac
done

while IFS= read -r variable; do
  case "$variable" in
    LISPTERM_FONT_EVIDENCE) ;;
    COMTERM_*|LISPTERM_*|MESA_*|LIBGL_*|__EGL_*|GALLIUM_DRIVER|EGL_PLATFORM|DRI_PRIME|GBM_BACKENDS_PATH|GBM_BACKEND|__GLX_VENDOR_LIBRARY_NAME)
      unset "$variable" ;;
  esac
done < <(compgen -e)
unset CL_SOURCE_REGISTRY ASDF_OUTPUT_TRANSLATIONS LD_LIBRARY_PATH LD_PRELOAD

export COMTERM_FONT='@font@' LISPTERM_FONT='@font@'
export LISPTERM_XKBCOMMON_LIBRARY='@deps@/lib/libxkbcommon.so.0'
export LISPTERM_GPU_RUNTIME='@deps@'
export __EGL_VENDOR_LIBRARY_FILENAMES='@deps@/share/glvnd/egl_vendor.d/50_mesa.json'
export LIBGL_DRIVERS_PATH='@deps@/lib/dri' GBM_BACKENDS_PATH='@deps@/lib/gbm'
cd '@sourceRoot@'
if [[ '@launchArtefact@' == fasl ]]; then
  export XDG_CACHE_HOME='@artefactRoot@/cache' LISPTERM_SBCL='@artefactRoot@/sbcl'
  exec '@bash@' -p bin/common-term "$@"
fi
exec '@deps@/bin/sbcl' --core '@artefactRoot@/launcher.core' --no-userinit --no-sysinit --non-interactive \
  --eval '(common-term:main (uiop:command-line-arguments))' --end-toplevel-options "$@"
