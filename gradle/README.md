# Gradle

https://gradle.org/

## Using Gradle

Run Gradle with the following command.

Bash:

```bash
docker \
	--context default \
	run \
        --entrypoint gradle \
		--interactive \
		--rm \
		--tty \
        --user gradle \
		--volume "${PWD}:/home/gradle/project" \
		--workdir /home/gradle/project \
	gradle \
	"$@"
```

Or use the [gradle](./gradle) script.

```shell
gradle <command>
```
