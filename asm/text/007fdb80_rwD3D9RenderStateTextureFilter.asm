.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9FilterModeConvTable:byte
extern __RwD3DDevice:byte
extern unk_884954:byte
extern unk_c9894c:byte
extern unk_c98950:byte
extern unk_c98954:byte
extern unk_c98960:byte
extern unk_c9a514:byte
extern unk_c9a51c:byte
public __rwD3D9RenderStateTextureFilter
public loc_7fdbb1
public loc_7fdc29
.text segment byte public use32 'CODE'
__rwD3D9RenderStateTextureFilter:
cmp dword ptr ds:[unk_c9a51c], 1
jle short loc_7fdbb1
mov eax, dword ptr ds:[__RwD3DDevice]
push 1
mov dword ptr ds:[unk_c9a51c], 1
mov dword ptr ds:[unk_c98960], 1
mov ecx, dword ptr [eax]
push 0Ah
push 0
push eax
call dword ptr [ecx + 0114h]
loc_7fdbb1:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9a514]
cmp eax, ecx
push edi
je short loc_7fdc29
mov edi, dword ptr [eax*8 + unk_884954]
push esi
mov esi, dword ptr [eax*8 + __RwD3D9FilterModeConvTable]
mov dword ptr ds:[unk_c9a514], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
mov dword ptr ds:[unk_c98950], esi
push 6
mov edx, dword ptr [eax]
push 0
push eax
call dword ptr [edx + 0114h]
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
mov dword ptr ds:[unk_c9894c], esi
push 5
mov ecx, dword ptr [eax]
push 0
push eax
call dword ptr [ecx + 0114h]
mov eax, dword ptr ds:[unk_c98954]
pop esi
cmp eax, edi
je short loc_7fdc29
mov eax, dword ptr ds:[__RwD3DDevice]
push edi
mov dword ptr ds:[unk_c98954], edi
push 7
mov edx, dword ptr [eax]
push 0
push eax
call dword ptr [edx + 0114h]
loc_7fdc29:
mov eax, 1
pop edi
ret
.text ends
end
