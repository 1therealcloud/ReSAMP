.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode10DeleteItemEPv:near
extern _ZN13CQuadTreeNodeD2Ev:near
extern _ZN13CQuadTreeNodedlEPv:near
extern _ZN17CEntryExitManager11mp_QuadTreeE:byte
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZdaPv:near
extern _ZdlPv:near
public _ZN17CEntryExitManager8ShutdownEv
public loc_440ba6
public loc_440bcc
public loc_440bd0
public loc_440bf9
public loc_440c03
public loc_440c0c
public loc_440c2c
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager8ShutdownEv:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
push ebx
push esi
mov esi, dword ptr [eax + 8]
xor ebx, ebx
cmp esi, ebx
push edi
je short loc_440bd0
mov edi, esi
imul edi, edi, 03Ch
loc_440ba6:
mov ecx, dword ptr [eax + 4]
mov dl, byte ptr [ecx + esi*1 - 1]
dec esi
sub edi, 03Ch
test dl, dl
js short loc_440bcc
mov ecx, dword ptr [eax]
add ecx, edi
je short loc_440bcc
push ecx
mov ecx, dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE]
call near ptr _ZN13CQuadTreeNode10DeleteItemEPv
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
loc_440bcc:
cmp esi, ebx
jne short loc_440ba6
loc_440bd0:
cmp eax, ebx
mov esi, eax
je short loc_440c0c
mov ecx, dword ptr [eax + 8]
cmp ecx, ebx
lea edi, [eax + 8]
jle short loc_440c03
cmp byte ptr [eax + 010h], bl
je short loc_440bf9
mov edx, dword ptr [eax]
push edx
call near ptr _ZdaPv
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZdaPv
add esp, 8
loc_440bf9:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0Ch], ebx
loc_440c03:
push esi
call near ptr _ZdlPv
add esp, 4
loc_440c0c:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE]
cmp ecx, ebx
mov dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE], ebx
mov esi, ecx
je short loc_440c2c
call near ptr _ZN13CQuadTreeNodeD2Ev
push esi
call near ptr _ZN13CQuadTreeNodedlEPv
add esp, 4
loc_440c2c:
pop edi
pop esi
mov dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE], ebx
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], ebx
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
