# work-containers

Containerfile definitions for apps useful for work

# Purpose

Define containers - either via Containerfiles, or by container image name - which provide applications useful in my day
to day work, but which:
* I don't want to install via my OS's package manager
* Aren't available in my OS's package channels, and which I don't want to bother adding a vendor package channel for

# Overview

Each directory contains a set of files:
* `Containerfile` (optional) - container definition for the application in question
* `vars.sh` - `bash` script `source`d to set variable for building and running the container - usually just `IMAGE_NAME`
* `build.sh` - builds the `Containerfile` and tags it with `IMAGE_NAME`, or pulls the vendor-provided container identified
  by `IMAGE_NAME`
* `env` - a `bash` file that can be `source`d in a shell session so you can run the container like a normal program
    * e.g. it may create an `alias` called `vault` so you can just run `vault` instead of `podman run --rm -it ...
      public.ecr.aws/hashicorp/vault:...`
* `<app_name>` (optional) - a wrapper script around `podman run`, which:
    * can be used instead of `env` to run the application, or
    * can be used from `env`, in cases where a simple `alias` isn't powerful enough to provide the application behavior
      desired
        * e.g. composing environment variables from multiple sources to pass into the container, etc.

# Usage

Add an application to your path/aliases by adding lines to your `.bashrc` to `source` the `env` files for the apps you
want to activate.

Maybe set up a nightly or weekly cron job to call the `build.sh` script for the ones you use.
