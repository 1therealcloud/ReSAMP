.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z22GetFirstObjectCallbackP8RwObjectPv
.text segment byte public use32 'CODE'
_Z22GetFirstObjectCallbackP8RwObjectPv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
