# Simpel Quartz 4 Docker Setup

Quartz is a fast, batteries-included static site generator that transforms Markdown content into fully functional websites.
This project is for simplifying the process of hosting it using Docker.

# Setup

Copy the `Dockerfile` and the `nginx.conf` into your folder.

Files inside your main folder will be ignored. These are your "private" files. Every other file you want to publish needs to be inside its own `publish` folder. The structure will be copied automatically. If you want to configure Quartz, you can put your Quartz settings into the `.quartz` folder, just as described in the official docs.

Nice.

Now we only need to build the Docker image and run it.
Make sure Docker and Git are installed by using:

```bash
docker --version
```

Now build the image:

```bash
docker build -t quartz-site .
docker run -p 8080:80 quartz-site
```

The website is now running on your computer on port `8080`.
