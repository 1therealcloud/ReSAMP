.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastVertexShaderUsed:byte
public __rwD3D9SetVertexShader
public loc_7f9fe1
.text segment byte public use32 'CODE'
__rwD3D9SetVertexShader:
mov eax, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
push esi
mov esi, dword ptr [esp + 8]
cmp eax, esi
je short loc_7f9fe1
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0170h]
test eax, eax
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], 0FFFFFFFFh
jl short loc_7f9fe1
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], esi
loc_7f9fe1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
