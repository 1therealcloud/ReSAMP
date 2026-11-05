.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCheat__RecruitCheatsEnabled:near
extern CPedAcquaintance__clear:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed23MakeThisPedJoinOurGroupEP4CPed:near
extern _ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb:near
extern _ZN13CAcquaintance17SetAsAcquaintanceEij:near
extern _ZN4CPad19GetGroupControlBackEv:near
extern _ZN4CPad22GetGroupControlForwardEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CPedType10GetPedFlagEi:near
extern __ftol2:near
extern sub_60a0a0:near
extern unk_858b38:byte
extern unk_858c4c:byte
public _ZN10CPlayerPed21ProcessGroupBehaviourEP4CPad
public loc_60d36f
public loc_60d3d8
public loc_60d409
public loc_60d418
public loc_60d425
public loc_60d434
public loc_60d4a2
public loc_60d4dc
public loc_60d4e9
public loc_60d4f8
public loc_60d520
public loc_60d559
public loc_60d55b
public loc_60d57c
public loc_60d592
public loc_60d596
.text segment byte public use32 'CODE'
_ZN10CPlayerPed21ProcessGroupBehaviourEP4CPad:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
push ebx
push ebp
push esi
mov esi, ecx
mov ebp, dword ptr [esi + 071Ch]
push edi
je short loc_60d36f
test ebp, ebp
jne short loc_60d36f
mov ebp, dword ptr [esi + 079Ch]
loc_60d36f:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
mov ebx, 0100h
jne near ptr loc_60d434
mov ecx, dword ptr [esp + 014h]
call near ptr _ZN4CPad22GetGroupControlForwardEv
test al, al
mov edi, dword ptr [esi + 0480h]
je short loc_60d3d8
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add word ptr [edi + 08Ah], ax
mov eax, dword ptr [esi + 0480h]
cmp word ptr [eax + 08Ah], 04B0h
jne short loc_60d434
test dword ptr [eax + 034h], ebx
jne short loc_60d434
mov ecx, esi
call near ptr sub_60a0a0
jmp short loc_60d434
loc_60d3d8:
mov ax, word ptr [edi + 08Ah]
test ax, ax
je short loc_60d425
cmp ax, 04B0h
jae short loc_60d425
test ebp, ebp
je short loc_60d418
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 3
jne short loc_60d418
cmp dword ptr [ebp + 0598h], 8
je short loc_60d409
call near ptr CCheat__RecruitCheatsEnabled
test al, al
je short loc_60d418
loc_60d409:
test dword ptr [edi + 034h], ebx
jne short loc_60d425
push ebp
mov ecx, esi
call near ptr _ZN10CPlayerPed23MakeThisPedJoinOurGroupEP4CPed
jmp short loc_60d425
loc_60d418:
push 0
push 1
push 1
mov ecx, esi
call near ptr _ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb
loc_60d425:
mov ecx, dword ptr [esi + 0480h]
mov word ptr [ecx + 08Ah], 0
loc_60d434:
mov edx, dword ptr [esi + 0480h]
test dword ptr [edx + 034h], ebx
jne near ptr loc_60d596
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr loc_60d4f8
mov ecx, dword ptr [esp + 014h]
call near ptr _ZN4CPad19GetGroupControlBackEv
test al, al
je short loc_60d4a2
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
mov edi, dword ptr [esi + 0480h]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add word ptr [edi + 088h], ax
mov eax, dword ptr [esi + 0480h]
cmp word ptr [eax + 088h], 04B0h
jb short loc_60d4f8
mov ecx, esi
call near ptr sub_60a0a0
jmp short loc_60d4f8
loc_60d4a2:
mov ecx, dword ptr [esi + 0480h]
mov ax, word ptr [ecx + 088h]
test ax, ax
je short loc_60d4e9
cmp ax, 04B0h
jae short loc_60d4e9
test ebp, ebp
je short loc_60d4dc
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 3
jne short loc_60d4dc
cmp dword ptr [ebp + 0598h], 8
jne short loc_60d4dc
push ebp
mov ecx, esi
call near ptr _ZN10CPlayerPed23MakeThisPedJoinOurGroupEP4CPed
jmp short loc_60d4e9
loc_60d4dc:
push 0
push 1
push 0
mov ecx, esi
call near ptr _ZN10CPlayerPed31TellGroupToStartFollowingPlayerEbbb
loc_60d4e9:
mov eax, dword ptr [esi + 0480h]
mov word ptr [eax + 088h], 0
loc_60d4f8:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and ecx, 01Fh
cmp cl, 6
jne near ptr loc_60d596
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_60d596
mov ebp, edi
imul ebp, ebp, 07C4h
nop
loc_60d520:
mov edx, dword ptr [ebx + 4]
mov al, byte ptr [edi + edx*1 - 1]
dec edi
sub ebp, 07C4h
test al, al
js short loc_60d592
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_60d592
cmp dword ptr [esi + 0598h], 8
jne short loc_60d592
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_60d559
mov eax, dword ptr [eax]
jmp short loc_60d55b
loc_60d559:
xor eax, eax
loc_60d55b:
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
push 6
jle short loc_60d57c
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 4
lea ecx, [esi + 04E0h]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
jmp short loc_60d592
loc_60d57c:
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 4
lea ecx, [esi + 04E0h]
call near ptr CPedAcquaintance__clear
loc_60d592:
test edi, edi
jne short loc_60d520
loc_60d596:
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
