.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_50E400
.text segment byte public use32 'CODE'
_sub_50E400:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], 03F800000h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
