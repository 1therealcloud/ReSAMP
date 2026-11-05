.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN9CRenderer21AddEntityToRenderListEP7CEntityf:near
extern unk_b745d0:byte
extern unk_c8e0e0:byte
public _ZN9CRenderer21ProcessLodRenderListsEv
public loc_553788
public loc_553798
public loc_5537a5
public loc_5537b0
public loc_5537c1
public loc_5537e5
public loc_55380b
public loc_553819
public loc_55382c
public loc_553843
public loc_553851
public loc_553864
public loc_553870
public loc_553880
public loc_553891
public loc_5538b2
public loc_5538bf
public loc_5538c2
public loc_5538ce
.text segment byte public use32 'CODE'
_ZN9CRenderer21ProcessLodRenderListsEv:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[unk_b745d0]
mov eax, offset unk_c8e0e0
xor ebx, ebx
cmp edi, eax
je short loc_5537a5
mov dl, 080h
loc_553788:
mov ecx, dword ptr [eax]
cmp ecx, ebx
je short loc_553798
test byte ptr [ecx + 01Ch], dl
jne short loc_553798
mov byte ptr [ecx + 035h], bl
mov dword ptr [eax], ebx
loc_553798:
mov edi, dword ptr ds:[unk_b745d0]
add eax, 8
cmp eax, edi
jne short loc_553788
loc_5537a5:
mov ebp, 02000000h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5537b0:
mov esi, offset unk_c8e0e0
cmp edi, esi
mov byte ptr [esp + 013h], bl
je near ptr loc_553843
loc_5537c1:
mov eax, dword ptr [esi]
cmp eax, ebx
je short loc_55382c
mov cl, byte ptr [eax + 034h]
db 03Ah,0CBh ; cmp cl, bl
jbe short loc_5537e5
movsx edx, byte ptr [eax + 035h]
movzx ecx, cl
cmp edx, ecx
jne short loc_5537e5
mov byte ptr [eax + 035h], bl
mov dword ptr [esi], ebx
mov byte ptr [esp + 013h], 1
jmp short loc_55382c
loc_5537e5:
mov ecx, dword ptr [eax + 030h]
cmp ecx, ebx
je short loc_55382c
movsx edx, word ptr [eax + 022h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp byte ptr [edx + 0Ch], 0FFh
jae short loc_55380b
cmp byte ptr [ecx + 035h], 080h
je short loc_55380b
test dword ptr [ecx + 01Ch], ebp
je short loc_55380b
mov byte ptr [ecx + 035h], bl
loc_55380b:
cmp dword ptr [eax + 018h], ebx
jne short loc_55382c
test dword ptr [ecx + 01Ch], ebp
je short loc_553819
mov byte ptr [ecx + 035h], 080h
loc_553819:
mov dword ptr [esi], ebx
mov byte ptr [eax + 035h], bl
movsx eax, word ptr [eax + 022h]
push ebx
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_55382c:
mov edi, dword ptr ds:[unk_b745d0]
add esi, 8
cmp esi, edi
jne short loc_5537c1
cmp byte ptr [esp + 013h], bl
jne near ptr loc_5537b0
loc_553843:
mov ecx, offset unk_c8e0e0
cmp edi, ecx
je short loc_553870
mov edx, 0FDFFFFFFh
loc_553851:
mov eax, dword ptr [ecx]
cmp eax, ebx
je short loc_553864
cmp byte ptr [eax + 035h], bl
jle short loc_553864
and dword ptr [eax + 01Ch], edx
mov byte ptr [eax + 035h], bl
mov dword ptr [ecx], ebx
loc_553864:
mov eax, dword ptr ds:[unk_b745d0]
add ecx, 8
cmp ecx, eax
jne short loc_553851
loc_553870:
mov eax, dword ptr ds:[unk_b745d0]
mov edi, offset unk_c8e0e0
cmp eax, edi
je short loc_5538ce
mov edi, edi
loc_553880:
mov esi, dword ptr [edi]
cmp esi, ebx
je short loc_5538c2
mov al, byte ptr [esi + 035h]
cmp al, 080h
je short loc_553891
db 03Ah,0C3h ; cmp al, bl
jne short loc_5538bf
loc_553891:
movsx ecx, word ptr [esi + 022h]
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
or eax, ebp
mov dword ptr [esi + 01Ch], eax
cmp byte ptr [ecx + 0Ch], 0FFh
je short loc_5538b2
or eax, 08000h
mov dword ptr [esi + 01Ch], eax
loc_5538b2:
mov edx, dword ptr [edi + 4]
push edx
push esi
call near ptr _ZN9CRenderer21AddEntityToRenderListEP7CEntityf
add esp, 8
loc_5538bf:
mov byte ptr [esi + 035h], bl
loc_5538c2:
mov eax, dword ptr ds:[unk_b745d0]
add edi, 8
cmp edi, eax
jne short loc_553880
loc_5538ce:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
