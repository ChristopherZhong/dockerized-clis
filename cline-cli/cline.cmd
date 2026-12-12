@ECHO OFF
IF NOT EXIST "%userprofile%\.cline" MKDIR "%userprofile%\.cline"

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
		--env CLINE_API_KEY ^
		--env GEMINI_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.cline:/home/node/.cline ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
	cline-cli ^
	%*
