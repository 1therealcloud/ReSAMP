.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureStreamGetSize:near
extern unk_c9ab74:byte
public _MatFXMaterialStreamGetSize
public loc_811998
public loc_8119b1
public loc_8119b8
public loc_8119d2
public loc_8119d7
public loc_8119ec
public loc_8119ee
public loc_8119fa
.text segment byte public use32 'CODE'
_MatFXMaterialStreamGetSize:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_8119fa
mov ecx, dword ptr [eax + 030h]
test ecx, ecx
je short loc_8119fa
push ebx
push esi
push edi
mov esi, 4
lea edi, [eax + 4]
mov ebx, 2
loc_811998:
mov eax, dword ptr [edi + 010h]
add esi, 4
dec eax
je short loc_8119b8
dec eax
je short loc_8119b1
sub eax, 2
jne short loc_8119ee
mov ecx, dword ptr [edi - 4]
add esi, 8
jmp short loc_8119d7
loc_8119b1:
mov ecx, dword ptr [edi]
add esi, 8
jmp short loc_8119d7
loc_8119b8:
mov ecx, dword ptr [edi]
add esi, 4
test ecx, ecx
mov eax, 4
je short loc_8119d2
push ecx
call near ptr _RwTextureStreamGetSize
add esp, 4
add eax, 010h
loc_8119d2:
mov ecx, dword ptr [edi + 4]
add esi, eax
loc_8119d7:
test ecx, ecx
mov eax, 4
je short loc_8119ec
push ecx
call near ptr _RwTextureStreamGetSize
add esp, 4
add eax, 010h
loc_8119ec:
add esi, eax
loc_8119ee:
add edi, 018h
dec ebx
jne short loc_811998
mov eax, esi
pop edi
pop esi
pop ebx
ret
loc_8119fa:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
