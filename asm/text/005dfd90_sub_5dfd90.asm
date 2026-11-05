.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _rand:near
public sub_5dfd90
public loc_5dfdde
public loc_5dfded
.text segment byte public use32 'CODE'
sub_5dfd90:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5dfded
cmp eax, 1
je short loc_5dfded
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_5dfded
cmp dword ptr [eax + 0460h], esi
jne short loc_5dfded
call near ptr _rand
cmp eax, 03FFFh
jge short loc_5dfdde
mov dl, byte ptr [edi + 038h]
mov ecx, dword ptr [esi + 058Ch]
pop edi
mov byte ptr [ecx + 01D2h], dl
pop esi
ret
loc_5dfdde:
mov eax, dword ptr [esi + 058Ch]
mov cl, byte ptr [edi + 039h]
mov byte ptr [eax + 01D2h], cl
loc_5dfded:
pop edi
pop esi
ret
.text ends
end
