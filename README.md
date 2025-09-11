<header>

<!--
  <<< Author notes: Course header >>>
  Include a 1280×640 image, course title in sentence case, and a concise description in emphasis.
  In your repository settings: enable template repository, add your 1280×640 social image, auto delete head branches.
  Add your open source license, GitHub uses the MIT license.
-->

# Publish to GitHub Packages

_Use GitHub Actions to publish your project to a Docker image._

</header>

<!--
  <<< Author notes: Step 2 >>>
  Start this step by acknowledging the previous step.
  Define terms and link to docs.github.com.
-->

## Step 1: Create the workflow file ✅ **CONCLUÍDO**

_You created a publishing workflow! :tada:_

We will add a `Dockerfile` to the `cd` branch. The `Dockerfile` contains a set of instructions that get stored in a `Docker Image`. If you'd like, you can [learn more about Dockerfiles](https://docs.docker.com/engine/reference/builder/).

### ✅ Activity: Create the workflow file - **IMPLEMENTADO**

1. ✅ Open a new browser tab, and work on the steps in your second tab while you read the instructions in this tab.
1. ✅ Navigate to the **Code** tab.
1. ✅ From the **main** branch dropdown, click on the **cd** branch.
1. ✅ Navigate to the `.github/workflows/` folder, then select **Add file** and click on **Create new file**.
1. ✅ In the **Name your file...** field, enter `publish.yml`.
1. ✅ Add the following to the `publish.yml` file:
   ```yml
   name: Publish to Docker
   on:
     push:
       branches:
         - main
   permissions:
     packages: write
     contents: read
   jobs:
     publish:
       runs-on: ubuntu-latest
       steps:
         - name: Checkout
           uses: actions/checkout@v4
         # Add your test steps here if needed...
         - name: Docker meta
           id: meta
           uses: docker/metadata-action@v5
           with:
             images: ghcr.io/dronreef2/publish-packages/game
             tags: type=sha
         - name: Login to GHCR
           uses: docker/login-action@v3
           with:
             registry: ghcr.io
             username: ${{ github.repository_owner }}
             password: ${{ secrets.GITHUB_TOKEN }}
         - name: Build container
           uses: docker/build-push-action@v5
           with:
             context: .
             push: true
             tags: ${{ steps.meta.outputs.tags }}
   ```
1. ✅ Replace `YOURNAME` with your username (`dronreef2`).
1. ✅ Make sure that the image name is unique (`ghcr.io/dronreef2/publish-packages/game`).
1. ✅ Commit your changes.
1. ✅ (optional) Create a pull request to view all the changes you'll make throughout this course. Click the **Pull Requests** tab, click **New pull request**, set `base: main` and `compare:cd`.
1. ✅ Wait about 20 seconds then refresh this page (the one you're following instructions from). [GitHub Actions](https://docs.github.com/en/actions) will automatically update to the next step.

### 🎉 **Resultado da Implementação**

- **Workflow Criado**: `.github/workflows/publish.yml` ✅
- **Dockerfile Criado**: Infraestrutura moderna com Nginx otimizado ✅
- **Imagem Publicada**: `ghcr.io/dronreef2/publish-packages/game:sha-619f1ba` ✅
- **Status do Workflow**: Executado com sucesso em ~20 segundos ✅

**Para executar a imagem:**
```bash
docker run -d -p 8080:80 ghcr.io/dronreef2/publish-packages/game:sha-619f1ba
```

Acesse: http://localhost:8080 para jogar Tic Tac Toe!

<footer>

<!--
  <<< Author notes: Footer >>>
  Add a link to get support, GitHub status page, code of conduct, license link.
-->

---

Get help: [Post in our discussion board](https://github.com/orgs/skills/discussions/categories/publish-packages) &bull; [Review the GitHub status page](https://www.githubstatus.com/)

&copy; 2023 GitHub &bull; [Code of Conduct](https://www.contributor-covenant.org/version/2/1/code_of_conduct/code_of_conduct.md) &bull; [MIT License](https://gh.io/mit)

</footer>
