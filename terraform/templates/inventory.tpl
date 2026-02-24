[haproxy]
%{ for ip in haproxy_ips ~}
${ip}
%{ endfor ~}

[monitoring]
%{ for ip in monitoring_ips ~}
${ip}
%{ endfor ~}

[k8s_masters]
%{ for ip in master_ips ~}
${ip}
%{ endfor ~}

[k8s_workers]
%{ for ip in worker_ips ~}
${ip}
%{ endfor ~}

[k8s:children]
k8s_masters
k8s_workers

[all:vars]
ansible_user=user
ansible_ssh_private_key_file=~/.ssh/id_rsa
