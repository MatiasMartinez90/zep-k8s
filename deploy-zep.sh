#!/bin/bash

echo "=== Desplegando ZEP en K3s ==="

# Crear namespace
echo "1. Creando namespace..."
kubectl apply -f 01-namespace.yaml

# Aplicar secrets
echo "2. Aplicando secrets..."
kubectl apply -f 02-secrets.yaml

# Aplicar configmaps
echo "3. Aplicando configmaps..."
kubectl apply -f 04-configmaps.yaml

# Crear PVC
echo "4. Creando PVC..."
kubectl apply -f 06-zep-pvc.yaml

# Desplegar ZEP NLP server
echo "5. Desplegando ZEP NLP server..."
kubectl apply -f 09-zep-nlp-deployment.yaml

# Desplegar ZEP App
echo "6. Desplegando ZEP App..."
kubectl apply -f 08-zep-deployment.yaml

# Crear servicios
echo "7. Creando servicios..."
kubectl apply -f 10-zep-services.yaml

# Crear ingress
echo "8. Creando ingress..."
kubectl apply -f 11-zep-ingress.yaml

echo "=== Despliegue completado ==="
echo "Verificando estado de los pods..."
kubectl get pods -n zep

echo ""
echo "Verificando servicios..."
kubectl get svc -n zep

echo ""
echo "Verificando ingress..."
kubectl get ingress -n zep

echo ""
echo "ZEP estará disponible en: https://devzep.cloud-it.com.ar"
echo ""
echo "Para monitorear el progreso:"
echo "kubectl logs -f deployment/zep-app -n zep"
echo "kubectl logs -f deployment/zep-nlp -n zep"