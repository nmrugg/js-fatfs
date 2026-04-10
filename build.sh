make -C src clean
make -C src
cp dist/fatfs.js ../disk-reader-test/js-fatfs/dist/
cp dist/fatfs.wasm ../disk-reader-test/js-fatfs/dist/
cp dist/fatfs.js ../../../client/js/vendor/
cp dist/fatfs.wasm ../../../client/js/vendor/
