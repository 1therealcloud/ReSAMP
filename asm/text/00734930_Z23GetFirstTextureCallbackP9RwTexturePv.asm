.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z23GetFirstTextureCallbackP9RwTexturePv
.text segment byte public use32 'CODE'
_Z23GetFirstTextureCallbackP9RwTexturePv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
