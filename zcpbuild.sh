zconbt -p zcpingService.properties -f zcpingService.sar
zconbt -pd zcpingApiProject -f zcpingApi.aar
cp zcpingService.sar /var/zosconnect/v3r0/servers/defaultServer/resources/zosconnect/services/zcpingService.sar
cp zcpingApi.aar /var/zosconnect/v3r0/servers/defaultServer/resources/zosconnect/apis/zcpingApi.aar

