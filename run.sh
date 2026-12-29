cd build
./premake5-x86 --cc=clang ninja
ninja $1
cd ../out
$1/bm ${@:2}
cd ..
