#!@bash@ -p
set -euo pipefail
unset CL_SOURCE_REGISTRY ASDF_OUTPUT_TRANSLATIONS LD_LIBRARY_PATH LD_PRELOAD
export HOME='@empty@' XDG_CACHE_HOME='@cache@' XDG_CONFIG_HOME='@empty@' XDG_CONFIG_DIRS='@empty@' \
  XDG_DATA_HOME='@empty@' XDG_DATA_DIRS='@empty@'
exec '@deps@/bin/sbcl' --noinform --disable-ldb --lose-on-corruption --end-runtime-options \
  --no-userinit --no-sysinit --non-interactive \
  --load '@driver@' \
  --eval '(ttest-engine-child:main "@sourceRoot@/")'
