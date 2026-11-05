.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeleteVertexDeclaration:near
extern unk_c9ab40:byte
extern unk_c9ab44:byte
extern unk_c9ab48:byte
extern unk_c9ab4c:byte
public sub_80dfb0
public loc_80dfc8
public loc_80dfe0
public loc_80dff8
public loc_80e010
.text segment byte public use32 'CODE'
sub_80dfb0:
mov eax, dword ptr ds:[unk_c9ab40]
push esi
xor esi, esi
cmp eax, esi
je short loc_80dfc8
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr ds:[unk_c9ab40], esi
loc_80dfc8:
mov eax, dword ptr ds:[unk_c9ab4c]
cmp eax, esi
je short loc_80dfe0
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c9ab4c], esi
loc_80dfe0:
mov eax, dword ptr ds:[unk_c9ab48]
cmp eax, esi
je short loc_80dff8
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c9ab48], esi
loc_80dff8:
mov eax, dword ptr ds:[unk_c9ab44]
cmp eax, esi
je short loc_80e010
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c9ab44], esi
loc_80e010:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
