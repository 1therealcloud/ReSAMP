.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _doexit:near
public _exit
.text segment byte public use32 'CODE'
_exit:
push 0
push 0
push dword ptr [esp + 0Ch]
call near ptr _doexit
add esp, 0Ch
ret
.text ends
end
