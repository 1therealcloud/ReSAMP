.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwD3D9DeleteVertexShader
.text segment byte public use32 'CODE'
_RwD3D9DeleteVertexShader:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 8]
ret
db 090h,090h,090h,090h,090h
.text ends
end
