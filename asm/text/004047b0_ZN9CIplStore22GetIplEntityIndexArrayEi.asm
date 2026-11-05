.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _iplInstBlocks:byte
public _ZN9CIplStore22GetIplEntityIndexArrayEi
.text segment byte public use32 'CODE'
_ZN9CIplStore22GetIplEntityIndexArrayEi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _iplInstBlocks]
ret
db 090h,090h,090h,090h
.text ends
end
