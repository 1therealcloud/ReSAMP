.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
public __rwD3D9SetFVF
public loc_7f9f60
public loc_7f9f66
.text segment byte public use32 'CODE'
__rwD3D9SetFVF:
mov eax, dword ptr ds:[__rwD3D9LastFVFUsed]
push esi
mov esi, dword ptr [esp + 8]
cmp eax, esi
je short loc_7f9f66
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0164h]
or ecx, 0FFFFFFFFh
test eax, eax
mov dword ptr ds:[__rwD3D9LastFVFUsed], ecx
jl short loc_7f9f60
mov dword ptr ds:[__rwD3D9LastFVFUsed], esi
loc_7f9f60:
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], ecx
loc_7f9f66:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
