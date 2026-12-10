@ECHO OFF
IF NOT EXIST "%userprofile%\.config\kilo" MKDIR "%userprofile%\.config\kilo"
IF NOT EXIST "%userprofile%\.local\share\kilo" MKDIR "%userprofile%\.local\share\kilo"

IF EXIST "%userprofile%\.gitconfig\" (
	ECHO error: %userprofile%\.gitconfig exists but is not a file 1>&2
	EXIT /B 1
)
IF NOT EXIST "%userprofile%\.gitconfig" TYPE NUL > "%userprofile%\.gitconfig"

docker ^
	run ^
		--interactive ^
		--rm ^
		--tty ^
		--env OPENROUTER_API_KEY ^
		--env ANTHROPIC_API_KEY ^
		--env OPENAI_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.config\kilo:/home/node/.config/kilo ^
		--volume %userprofile%\.local\share\kilo:/home/node/.local/share/kilo ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
	kilo-cli ^
	%*
