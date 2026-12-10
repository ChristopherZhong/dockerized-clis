@ECHO OFF
IF NOT EXIST "%userprofile%\.pi\agent" MKDIR "%userprofile%\.pi\agent"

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
		--env GEMINI_API_KEY ^
		--env DEEPSEEK_API_KEY ^
		--env GROQ_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.pi\agent:/home/node/.pi/agent ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
	pi-cli ^
	%*
