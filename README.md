Runs up a lowkey with a ClusterIP service in front of it. Aliases the localhost vault as lowkey-vault-service.lowkey-vault.svc.cluster.local:8443

Fires up a curl from a one-off Job, which should emit `{"value":[]}` as there are no keys installed initially.

```
minikube delete && minikube start
./test.sh
namespace/lowkey-vault created
deployment.apps/lowkey-vault-deployment created
service/lowkey-vault-service created
deployment.apps/lowkey-vault-deployment condition met
job.batch/curl-lowkey-vault-job created
job.batch/curl-lowkey-vault-job condition met
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    12    0    12    0     0     62      0 --:--:-- --:--:-- --:--:--    62
{"value":[]}
```
