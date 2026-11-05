.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode10DeleteItemEPv:near
extern _ZN17CEntryExitManager11mp_QuadTreeE:byte
extern _ZN17CEntryExitManager12ms_bDisabledE:byte
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
extern _ZN17CEntryExitManager20EnableBurglaryHousesEb:near
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZN17CEntryExitManager30ResetAreaCodeForVisibleObjectsEv:near
extern unk_96a7d4:byte
public _ZN17CEntryExitManager18ShutdownForRestartEv
public loc_440c60
public loc_440ccd
public loc_440cd3
public loc_440cda
public loc_440cfd
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager18ShutdownForRestartEv:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
push esi
push edi
mov edi, dword ptr [ecx + 8]
xor esi, esi
cmp edi, esi
je near ptr loc_440cda
push ebp
mov ebp, edi
imul ebp, ebp, 03Ch
jmp short loc_440c60
nop
nop
nop
loc_440c60:
mov eax, dword ptr [ecx + 4]
mov dl, byte ptr [eax + edi*1 - 1]
dec edi
sub ebp, 03Ch
test dl, dl
js short loc_440cd3
mov eax, dword ptr [ecx]
add eax, ebp
je short loc_440cd3
or byte ptr [eax + 031h], 040h
mov ax, word ptr [eax + 030h]
test ah, ah
jns short loc_440ccd
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
mov al, byte ptr [edx + edi*1]
test al, al
js short loc_440cd3
mov esi, dword ptr [ecx]
mov ecx, dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE]
add esi, ebp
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
or byte ptr [edx + eax*1], 080h
add eax, edx
cmp edx, dword ptr [ecx + 0Ch]
jge short loc_440ccd
mov dword ptr [ecx + 0Ch], edx
loc_440ccd:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
loc_440cd3:
xor esi, esi
cmp edi, esi
jne short loc_440c60
pop ebp
loc_440cda:
push esi
call near ptr _ZN17CEntryExitManager20EnableBurglaryHousesEb
mov eax, dword ptr ds:[unk_96a7d4]
add esp, 4
cmp eax, esi
je short loc_440cfd
call near ptr _ZN17CEntryExitManager30ResetAreaCodeForVisibleObjectsEv
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], esi
mov dword ptr ds:[unk_96a7d4], esi
loc_440cfd:
pop edi
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], esi
mov byte ptr ds:[_ZN17CEntryExitManager12ms_bDisabledE], 0
pop esi
ret
db 090h,090h,090h
.text ends
end
