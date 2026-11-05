.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _doexit:near
public __exit
.text segment byte public use32 'CODE'
__exit:
push 0
push 1
push dword ptr [esp + 0Ch]
call near ptr _doexit
add esp, 0Ch
ret
.text ends
end
