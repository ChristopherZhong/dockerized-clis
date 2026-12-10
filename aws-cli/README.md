# AWS Command Line Interface (CLI)

https://aws.amazon.com/cli/

## Using the AWS CLI

Run the AWS CLI with the following command.

<details name="aws-shell" open>
<summary><b>Bash</b></summary>

```bash
docker \
	--context default \
	run \
		--interactive \
		--rm \
		--tty \
		--volume "${HOME}/.aws:/root/.aws" \
		--volume "${PWD}:/aws" \
	amazon/aws-cli \
	"$@"
```

</details>

<details name="aws-shell">
<summary><b>CMD</b></summary>

```cmd
@docker ^
    --context default ^
    run ^
        --interactive ^
        --rm ^
        --tty ^
        --volume %userprofile%\.aws:/root/.aws ^
        --volume %cd%:/aws ^
    amazon/aws-cli ^
    %*
```

</details>

Or use the [aws](./aws) or [aws.cmd](./aws.cmd) script.

```shell
aws <command>
```
