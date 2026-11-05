.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72F610
.text segment byte public use32 'CODE'
_sub_72F610:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax - 010h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
