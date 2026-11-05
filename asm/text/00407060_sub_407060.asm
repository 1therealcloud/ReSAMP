.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_407060
.text segment byte public use32 'CODE'
_sub_407060:
mov eax, dword ptr [esp + 4]
shl eax, 5
mov al, byte ptr [eax + ecx*1 + 4]
ret 4
db 090h,090h
.text ends
end
