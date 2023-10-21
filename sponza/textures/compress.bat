@echo off
set foo=
for %%f in (*.png) do call :test %%f

goto :eof

:test
	set file=%1
	if [%file:~-9%]==[_bump.png] (
		rem _bump: 8bit
		set type=bump
		set pack=BC4_UNORM
	) else if [%file:~-9%]==[_mask.png] (
		rem _mask:  1bit
		set type=mask
		set pack=BC4_UNORM
	) else (
		rem includes _gloss: 32bit, strictly it's {r=g=b,a}, 
		rem _spec is mostly 8bit
		set type=other
		set pack=BC7_UNORM
	)
	rem echo %type%: %file%
	C:\Users\Administrator.DHAMMOND\Downloads\texconv.exe -y -f %pack% %file%
	exit /b 0
