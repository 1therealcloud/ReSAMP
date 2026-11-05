.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups11RemoveGroupEi:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN4CPedD2Ev:near
extern _ZTV10CPlayerPed:byte
extern _eh_handler_6093b0:near
public _ZN10CPlayerPedD2Ev
public loc_609414
public loc_60944c
public loc_60946a
.text segment byte public use32 'CODE'
_ZN10CPlayerPedD2Ev:
push -1
push offset _eh_handler_6093b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV10CPlayerPed
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 048h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_609414
mov eax, ecx
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea eax, [eax + eax*4]
mov eax, dword ptr [ecx + eax*4]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov eax, dword ptr [esi + 0480h]
add esp, 4
mov dword ptr [eax + 048h], 0
loc_609414:
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 04Ch]
test ecx, ecx
je short loc_60944c
mov eax, ecx
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov eax, dword ptr [eax + edx*4]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov eax, dword ptr [esi + 0480h]
add esp, 4
mov dword ptr [eax + 04Ch], 0
loc_60944c:
test dword ptr [esi + 0478h], 0200000h
jne short loc_60946a
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
push ecx
call near ptr _ZN10CPedGroups11RemoveGroupEi
add esp, 4
loc_60946a:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN4CPedD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
