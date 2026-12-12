@ECHO OFF
IF NOT EXIST "%userprofile%\.dsh" MKDIR "%userprofile%\.dsh"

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
		--env DEEPSEEK_API_KEY ^
		--env OPENROUTER_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.dsh:/home/node/.dsh ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
	deepseek-harness ^
	%*
