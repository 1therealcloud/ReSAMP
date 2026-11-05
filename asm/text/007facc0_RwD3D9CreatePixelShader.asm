.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
public _RwD3D9CreatePixelShader
.text segment byte public use32 'CODE'
_RwD3D9CreatePixelShader:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 01A8h]
xor ecx, ecx
test eax, eax
setge cl
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
