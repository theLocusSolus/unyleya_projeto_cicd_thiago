# unyleya_projeto_cicd_thiago

Aplicação exemplo **MobEAD** (fork de `osanam-giordane/MobEAD`) usada no projeto de CI/CD da Unyleya.

## Esteira de CI

```
Developer (VS Code + Git) -> GitHub -> AWS CodePipeline (Unyleya_Projeto_DevOps)
                                         -> AWS CodeBuild (docker build/push)
                                         -> Amazon ECR Public
```

- **Gatilho:** push na branch `main`, via conexão AWS CodeConnections com o GitHub.
- **Build:** `buildspec.yml` faz o build da imagem com o `Dockerfile` (nginx:alpine).
- **Registro público:** `public.ecr.aws/p4z0r0x6/unyleya_projeto_cicd`
  (tags `latest` e o SHA curto do commit).

## Executar a imagem

```bash
docker run -d -p 8080:80 public.ecr.aws/p4z0r0x6/unyleya_projeto_cicd:latest
```

Acesse `http://localhost:8080`.

> Observação: o enunciado previa Azure DevOps + Docker Hub. Como o cadastro na
> Microsoft não foi concluído (cartões recusados na verificação), a esteira foi
> implementada na AWS, com serviços equivalentes. O arquivo `azure-pipelines.yml`
> foi mantido como referência da versão para Azure DevOps.
