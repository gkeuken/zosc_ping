Install Instructions:

Setup zconbt on z/OS:
copy /usr/lpp/IBM/zosconnect/zconbt.zip to location to unpack the utility (perhaps /u/your_home/zconbt)
cd /u/your_home/zconbt
jar -xvf zconbt
chmod 750 zconbt/bin/*

Setup and Copy z/OS Connect artifacts
mkdir /u/your_home/zosc-ping 
  (copy ZCP* files and zcpingService.properties here)

mkdir /u/your_home/zosc-ping/zcpingApiProject 
  (copy package.xml here)

mkdir /u/your_home/zosc-ping/zcpingApiProject/api-docs  
 (copy/move swagger.json file here)

Ensure z/OS Connect has cicsConn setup in server.xml

Compile ZCPING .. see cicscmp.jcl for sample JCL

Define ZCPING in CICS and ensure ZCPING was linked into a library in DFHRPL concatenation

Run zcpbuild.sh

Refresh z/OS Connect (eg. F ZOSCSRV,ZCON,REFRESH .. or recycle task)

Run curl:
curl -k -u user:pwd -X POST https://zos_host:zosconnect_port/zcping/ping -H "Content-Type: application/json" -d '{
    "ZCPINGOperation": {
      "ping_commarea": {
        "ping_echo": "Test IPIC"
      }
    }
  }'

You should get response something like this:
{"ZCPINGOperationResponse":{"ping_commarea":{"ping_applid":"CICSTS63","ping_echo":"Test IPIC","ping_time":"14:59:29","ping_date":"2026-12-14","ping_taskn":115}}}
