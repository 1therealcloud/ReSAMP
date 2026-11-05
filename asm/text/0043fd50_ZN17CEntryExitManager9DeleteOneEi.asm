.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode10DeleteItemEPv:near
extern _ZN17CEntryExitManager11mp_QuadTreeE:byte
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
public _ZN17CEntryExitManager9DeleteOneEi
public loc_43fdaa
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager9DeleteOneEi:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov eax, dword ptr [ecx + 4]
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [eax + esi*1]
test al, al
js short loc_43fdaa
mov eax, dword ptr [ecx]
imul esi, esi, 03Ch
mov ecx, dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE]
add esi, eax
push ebx
push esi
call near ptr _ZN13CQuadTreeNode10DeleteItemEPv
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
sub esi, dword ptr [ecx]
mov eax, 088888889h
imul esi
add edx, esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [edx + eax*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop ebx
jge short loc_43fdaa
mov dword ptr [ecx + 0Ch], edx
loc_43fdaa:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
