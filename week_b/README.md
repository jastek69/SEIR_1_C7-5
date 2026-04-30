0 Authentication via gitbash

Use Application Default Credentials (ADC):

        gcloud auth application-default login

JSON option though ADC is preferred method:
ADC JSON is created here on Windows:

        C:/Users/<your-user>/AppData/Roaming/gcloud/application_default_credentials.json

1 Run 0-authentication.tf

        terraform init
        terraform validate
        terraform plan
        terraform apply

2 Bucket---> Make a bucket

The GCS backend bucket must be created first, before terraform init,
because Terraform cannot use a backend that does not already exist.

3 Run
0-authentication.tf
1-backend.tf

        terraform init -reconfigure
        terraform validate
        terraform plan
        terraform apply

4) Run
0-authentication.tf
1-backend.tf
2-vpc

        terraform init 
        terraform validate
        terraform plan
        terraform apply  




VM

If your script fails then run

        sudo journalctl -u google-startup-scripts.service


Gate Check:
Notes:
        The script will auto-read vm_external_ip from Terraform output if VM_IP is not set.

To run:
       `./python/gate_http.sh`
       or
       `bash ./python/gate_http.sh`

Optional manual override:
        `export VM_IP="$(terraform output -raw vm_external_ip)"`
        `./python/gate_http.sh`


