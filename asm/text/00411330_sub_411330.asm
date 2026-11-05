.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode10DeleteItemEPv:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern _ZN9CColStore12ms_pQuadTreeE:byte
extern sub_410730:near
public sub_411330
public loc_411349
public loc_411352
public loc_411368
public loc_411375
public loc_41137e
public loc_41139d
public loc_4113a4
public loc_4113ce
.text segment byte public use32 'CODE'
sub_411330:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov eax, dword ptr [ecx + 4]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp byte ptr [eax + esi*1], 0
jns short loc_411349
xor eax, eax
jmp short loc_411352
loc_411349:
mov edx, dword ptr [ecx]
mov eax, esi
imul eax, eax, 02Ch
add eax, edx
loc_411352:
mov dl, byte ptr [eax + 028h]
test dl, dl
je short loc_411368
push esi
call near ptr sub_410730
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
add esp, 4
loc_411368:
mov edx, dword ptr [ecx + 4]
cmp byte ptr [edx + esi*1], 0
jns short loc_411375
xor eax, eax
jmp short loc_41137e
loc_411375:
mov edx, dword ptr [ecx]
mov eax, esi
imul eax, eax, 02Ch
add eax, edx
loc_41137e:
mov ecx, dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE]
push eax
call near ptr _ZN13CQuadTreeNode10DeleteItemEPv
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov eax, dword ptr [ecx + 4]
cmp byte ptr [eax + esi*1], 0
jns short loc_41139d
xor esi, esi
jmp short loc_4113a4
loc_41139d:
mov eax, dword ptr [ecx]
imul esi, esi, 02Ch
add esi, eax
loc_4113a4:
sub esi, dword ptr [ecx]
mov eax, 02E8BA2E9h
imul esi
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [edx + eax*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop esi
pop ebx
jge short loc_4113ce
mov dword ptr [ecx + 0Ch], edx
loc_4113ce:
ret
db 090h
.text ends
end
