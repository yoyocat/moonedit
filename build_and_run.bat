@call "D:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64 %*

moon build --target native
cp "C:\Users\qtxie\Downloads\SDL3.dll" ".\target\native\release\build\main"
cp "C:\Users\qtxie\Downloads\SDL3_ttf.dll" ".\target\native\release\build\main"
.\target\native\release\build\main\main.exe