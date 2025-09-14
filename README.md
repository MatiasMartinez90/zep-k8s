# ZEP Kubernetes Deployment

Este repositorio contiene los manifests de Kubernetes para desplegar ZEP (Long-Term Memory for AI Assistants) en un cluster K8s.

## 🏗️ Arquitectura

- **ZEP App**: Aplicación principal de ZEP con interfaz web
- **ZEP NLP**: Servidor NLP para procesamiento de texto
- **PostgreSQL + pgvector**: Base de datos con extensión vector para embeddings
- **Ingress**: Traefik con cert-manager para HTTPS automático

## 📦 Componentes

- `01-namespace.yaml` - Namespace ZEP
- `02-secrets.yaml` - Secretos para DB y OpenAI API Key
- `04-configmaps.yaml` - Configuraciones de ZEP
- `06-zep-pvc.yaml` - PVC para almacenamiento
- `07-pgvector-deployment.yaml` - PostgreSQL con pgvector
- `08-zep-deployment.yaml` - ZEP App principal
- `09-zep-nlp-deployment.yaml` - ZEP NLP server
- `10-zep-services.yaml` - Services para ZEP App y NLP
- `11-zep-ingress.yaml` - Ingress con HTTPS

## 🚀 Despliegue Manual

1. **Configurar secrets:**
   ```bash
   # Editar 02-secrets.yaml con tus credenciales
   kubectl apply -f 02-secrets.yaml
   ```

2. **Ejecutar deploy:**
   ```bash
   chmod +x deploy-zep.sh
   ./deploy-zep.sh
   ```

## 🔧 GitHub Actions

El repositorio incluye un workflow de GitHub Actions para deployment automático.

### Secrets requeridos:

- `KUBE_CONFIG` - Kubeconfig base64 encoded
- `ZEP_OPENAI_API_KEY` - API Key de OpenAI
- `ZEP_AUTH_SECRET` - Secret de autenticación de ZEP
- `ZEP_DB_PASSWORD` - Contraseña de PostgreSQL

### Para configurar los secrets:

```bash
# Codificar kubeconfig
cat ~/.kube/config | base64

# Agregar en GitHub Settings > Secrets and variables > Actions
```

## 🌐 Acceso

Una vez desplegado, ZEP estará disponible en:

- **Frontend**: https://your-domain.com/admin
- **API**: https://your-domain.com/api/v1/

## 📋 Requisitos

- Cluster K8s con Traefik Ingress Controller
- cert-manager instalado
- Storage class `nfs-dynamic` (o cambiar en los manifests)

## 🔍 Verificación

```bash
# Ver estado de pods
kubectl get pods -n zep

# Ver servicios
kubectl get svc -n zep

# Ver ingress
kubectl get ingress -n zep

# Ver logs
kubectl logs -f deployment/zep-app -n zep
```

## ⚙️ Configuración

### Variables importantes:

- **OpenAI API Key**: Para embeddings y procesamiento de texto
- **Database**: PostgreSQL con extensión pgvector
- **Storage**: PVC para persistencia de datos
- **Ingress**: Configurado para HTTPS automático

### Personalización:

1. Cambiar el dominio en `11-zep-ingress.yaml`
2. Ajustar recursos en los deployments según tu cluster
3. Modificar storage class si es necesario

## 🛠️ Troubleshooting

```bash
# Verificar logs de ZEP
kubectl logs -l app=zep,component=app -n zep

# Verificar logs de PostgreSQL
kubectl logs -l app=pgvector -n zep

# Verificar conexión a base de datos
kubectl exec -it deployment/zep-app -n zep -- sh
```

## 📚 Documentación

- [ZEP Documentation](https://docs.getzep.com/)
- [ZEP GitHub](https://github.com/getzep/zep)