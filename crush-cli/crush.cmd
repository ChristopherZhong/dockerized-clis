@ECHO OFF
IF NOT EXIST "%userprofile%\.config\crush" MKDIR "%userprofile%\.config\crush"
IF NOT EXIST "%userprofile%\.local\share\crush" MKDIR "%userprofile%\.local\share\crush"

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
		--env ANTHROPIC_API_KEY ^
		--env OPENAI_API_KEY ^
		--env OPENROUTER_API_KEY ^
		--env GROQ_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.config\crush:/home/agent/.config/crush ^
		--volume %userprofile%\.local\share\crush:/home/agent/.local/share/crush ^
		--volume %userprofile%\.gitconfig:/home/agent/.gitconfig:ro ^
		--volume %cd%:/workspace ^
	crush-cli ^
	%*
