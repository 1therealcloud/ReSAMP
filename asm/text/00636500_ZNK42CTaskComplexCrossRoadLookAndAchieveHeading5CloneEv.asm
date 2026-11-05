.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV42CTaskComplexCrossRoadLookAndAchieveHeading:byte
extern _eh_handler_636500:near
public _ZNK42CTaskComplexCrossRoadLookAndAchieveHeading5CloneEv
public loc_636559
.text segment byte public use32 'CODE'
_ZNK42CTaskComplexCrossRoadLookAndAchieveHeading5CloneEv:
push -1
push offset _eh_handler_636500
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
push edi
push 014h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 018h], eax
je short loc_636559
mov eax, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
mov dword ptr [esp + 8], eax
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV42CTaskComplexCrossRoadLookAndAchieveHeading
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], ecx
mov eax, esi
loc_636559:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
