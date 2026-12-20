@ECHO OFF
PUSHD "%~dp0"
set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

echo DNS zorlamasini kaldiracak hizmeti yuklemek icin:
echo Bu batch dosyasini yonetici olarak calistirmaniz gerekmektedir.
echo Sag Tik - Yonetici Olarak Calistir.
echo Eger yonetici olarak calistirdiysaniz herhangi bir tusa basin.
echo ONEMLI: Windows ayarlarindan sifreli DNS (1.1.1.1, yalnizca HTTPS) acik olmalidir.
pause
sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"
sc create "GoodbyeDPI" binPath= "\"%CD%\%_arch%\goodbyedpi.exe\" -5 --set-ttl 5 --blacklist \"%CD%\blacklist.txt\"" start= "auto"
sc description "GoodbyeDPI" "Yalnizca Discord ve Roblox icin DPI asma (blacklist.txt)."
sc start "GoodbyeDPI"

POPD
