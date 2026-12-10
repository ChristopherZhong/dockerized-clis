@ECHO OFF
IF NOT EXIST "%userprofile%\.config\opencode" MKDIR "%userprofile%\.config\opencode"
IF NOT EXIST "%userprofile%\.local\share\opencode" MKDIR "%userprofile%\.local\share\opencode"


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
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.config\opencode:/home/node/.config/opencode ^
		--volume %userprofile%\.local\share\opencode:/home/node/.local/share/opencode ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	opencode ^
	%*
