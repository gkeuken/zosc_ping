//CICSCMP JOB ,CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID             
// SET CICSHLQ=CICSTS63.CICS                                 
// SET LEHLQ=CEE                                             
// SET COBOLHLQ=IGY.V6R5M0                                   
// SET CBLSRC=IBMUSER.JCL                                    
// SET CBLCPY=IBMUSER.JCL                                    
// SET ZCPLMOD=CBSA.CICSBSA.LOADLIB                          
// SET MEMBER=ZCPING                                         
//*                                                          
//COBOL  EXEC PGM=IGYCRCTL,REGION=0M,                        
//            PARM=(NODYNAM,RENT,LIST,MAP,XREF,              
//   'APOST,TRUNC(OPT),CICS')                                
//*  'APOST,TRUNC(OPT),CICS,ADATA')                          
//STEPLIB  DD DSN=&COBOLHLQ..SIGYCOMP,DISP=SHR               
//         DD DISP=SHR,DSN=&CICSHLQ..SDFHLOAD                
//SYSLIB   DD DISP=SHR,DSN=&CBLCPY                           
//         DD DISP=SHR,DSN=&LEHLQ..SCEESAMP                  
//         DD DISP=SHR,DSN=&CICSHLQ..SDFHCOB                 
//         DD DISP=SHR,DSN=&CICSHLQ..SDFHSAMP                
//         DD DISP=SHR,DSN=&LEHLQ..SCEESAMP                  
//SYSPRINT DD SYSOUT=*                                       
//SYSLIN    DD DISP=(,PASS),                                 
//          RECFM=FB,LRECL=80,DSORG=PO,                      
//          SPACE=(CYL,(5,5,5)),                             
//          DSN=&&MOD(&MEMBER)                               
//SYSUT1   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT2   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT3   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT4   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT5   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT6   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT7   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT8   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT9   DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))            
//SYSUT10  DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSUT11  DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSUT12  DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSUT13  DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSUT14  DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSUT15  DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSMDECK DD UNIT=SYSALLDA,SPACE=(TRK,(350,100))              
//SYSIN    DD DISP=SHR,DSN=&CBLSRC(&MEMBER)                    
//*                                                            
//*                                                            
//LKED   EXEC PGM=IEWL,REGION=4M,                              
//          PARM=(XREF,LIST,LET,RENT,'AMODE(31)','RMODE(ANY)'),
//          COND=(7,LT,COBOL)                                  
//SYSLIB   DD DISP=SHR,DSN=&CICSHLQ..SDFHLOAD                  
//         DD DSN=&LEHLQ..SCEELKED,DISP=SHR                    
//SYSUT1   DD UNIT=SYSDA,DCB=BLKSIZE=1024,                     
//            SPACE=(1024,(200,20))                            
//SYSPRINT DD SYSOUT=*                                         
//ZCPMOD   DD DISP=(OLD,PASS),                                 
//         DSN=&&MOD(&MEMBER)                                  
//SYSLMOD  DD DISP=SHR,DSN=&ZCPLMOD                            
//SYSDEFSD DD DUMMY                                            
//SYSLIN   DD *                                                
    INCLUDE ZCPMOD(ZCPING)                                     
    ENTRY ZCPING                                               
    NAME ZCPING(R)                                             
