{ ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      yt-dlp =
        (prev.yt-dlp.override {
          jsRuntime = final.nodejs;
        }).overrideAttrs
          (old: {
            makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
              "--add-flag"
              "--js-runtimes=node"
            ];
          });
    })
  ];
}
