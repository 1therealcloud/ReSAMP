.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode10DeleteItemEPv:near
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore8ms_pPoolE:byte
extern _ZN9CIplStore9RemoveIplEi:near
public _ZN9CIplStore13RemoveIplSlotEi
public loc_405b79
public loc_405b82
public loc_405b98
public loc_405ba5
public loc_405bae
public loc_405bcd
public loc_405bd4
public loc_405bfe
.text segment byte public use32 'CODE'
_ZN9CIplStore13RemoveIplSlotEi:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov eax, dword ptr [ecx + 4]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp byte ptr [eax + esi*1], 0
jns short loc_405b79
xor eax, eax
jmp short loc_405b82
loc_405b79:
mov edx, dword ptr [ecx]
mov eax, esi
imul eax, eax, 034h
add eax, edx
loc_405b82:
mov dl, byte ptr [eax + 02Dh]
test dl, dl
je short loc_405b98
push esi
call near ptr _ZN9CIplStore9RemoveIplEi
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 4
loc_405b98:
mov edx, dword ptr [ecx + 4]
cmp byte ptr [edx + esi*1], 0
jns short loc_405ba5
xor eax, eax
jmp short loc_405bae
loc_405ba5:
mov edx, dword ptr [ecx]
mov eax, esi
imul eax, eax, 034h
add eax, edx
loc_405bae:
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
push eax
call near ptr _ZN13CQuadTreeNode10DeleteItemEPv
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov eax, dword ptr [ecx + 4]
cmp byte ptr [eax + esi*1], 0
jns short loc_405bcd
xor esi, esi
jmp short loc_405bd4
loc_405bcd:
mov eax, dword ptr [ecx]
imul esi, esi, 034h
add esi, eax
loc_405bd4:
sub esi, dword ptr [ecx]
mov eax, 04EC4EC4Fh
imul esi
sar edx, 4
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
jge short loc_405bfe
mov dword ptr [ecx + 0Ch], edx
loc_405bfe:
ret
db 090h
.text ends
end
