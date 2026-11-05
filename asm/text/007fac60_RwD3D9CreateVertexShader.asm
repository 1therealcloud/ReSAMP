.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastVertexShaderUsed:byte
public _RwD3D9CreateVertexShader
public loc_7fac86
.text segment byte public use32 'CODE'
_RwD3D9CreateVertexShader:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 016Ch]
test eax, eax
jl short loc_7fac86
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], 0FFFFFFFFh
loc_7fac86:
xor ecx, ecx
test eax, eax
setge cl
mov eax, ecx
ret
.text ends
end
