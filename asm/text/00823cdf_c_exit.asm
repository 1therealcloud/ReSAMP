.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _doexit:near
public __c_exit
.text segment byte public use32 'CODE'
__c_exit:
push 1
push 1
push 0
call near ptr _doexit
add esp, 0Ch
ret
.text ends
end
