{ core }:
core.overrideAttrs (_: {
  name = "ttest-cadr-script-core";
  buildCommand = ''
    export HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR/cache"
    cd "$src"
    mkdir -p "$out/bin"
    sbcl --no-userinit --no-sysinit --non-interactive \
      --eval '(require :asdf)' \
      --eval '(asdf:load-asd (truename "ttest.asd"))' \
      --eval '(asdf:load-system "ttest/e2e")' \
      --eval '(asdf:clear-output-translations)' \
      --eval "(sb-ext:save-lisp-and-die \"$out/bin/peer\" :executable t :compression t)"
  '';
})
