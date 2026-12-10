@ECHO OFF
IF NOT EXIST "%userprofile%\.gemini" MKDIR "%userprofile%\.gemini"


IF EXIST "%userprofile%\.gitconfig\" (
	ECHO error: %userprofile%\.gitconfig exists but is not a file 1>&2
	EXIT /B 1
)
IF NOT EXIST "%userprofile%\.gitconfig" TYPE NUL > "%userprofile%\.gitconfig"

docker ^
	--context default ^
	run ^
		--interactive ^
		--rm ^
		--tty ^
		--env HOME=/home/node ^
		--env GEMINI_API_KEY ^
		--env GOOGLE_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.gemini:/home/node/.gemini ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	gemini-cli ^
	%*
