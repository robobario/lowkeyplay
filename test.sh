#!/bin/bash

kubectl apply -f lowkey.yaml
kubectl wait --namespace lowkey-vault \
  --for=condition=available deployment/lowkey-vault-deployment \
  --timeout=300s
kubectl apply -f test.yaml

kubectl wait --namespace lowkey-vault \
  --for=condition=complete job/curl-lowkey-vault-job \
  --timeout=300s

POD_NAME=$(kubectl get pods -n lowkey-vault -l job-name=curl-lowkey-vault-job -o jsonpath='{.items[0].metadata.name}')
kubectl logs $POD_NAME -n lowkey-vault
kubectl delete -f test.yaml
