.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwD3D9DynamicVertexBufferUnlock
.text segment byte public use32 'CODE'
_RwD3D9DynamicVertexBufferUnlock:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
xor edx, edx
test eax, eax
setge dl
mov eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
