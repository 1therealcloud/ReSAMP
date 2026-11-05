.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
public __rwD3D9SetVertexDeclaration
public loc_7f9fa0
public loc_7f9fa6
.text segment byte public use32 'CODE'
__rwD3D9SetVertexDeclaration:
mov eax, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
push esi
mov esi, dword ptr [esp + 8]
cmp eax, esi
je short loc_7f9fa6
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 015Ch]
or ecx, 0FFFFFFFFh
test eax, eax
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], ecx
jl short loc_7f9fa0
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], esi
loc_7f9fa0:
mov dword ptr ds:[__rwD3D9LastFVFUsed], ecx
loc_7f9fa6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
