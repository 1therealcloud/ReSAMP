.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8700D4__constructor:near
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:near
extern _ZN5CTasknwEj:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_444530:near
extern random:near
extern unk_86fcb0:byte
public _ZN9CGangWars17TellGangMembersToEi
public loc_44456c
public loc_444574
public loc_444638
public loc_44463a
public loc_444678
public loc_4446b1
public loc_4446b3
public loc_4446f1
public loc_444735
public loc_444737
public loc_444772
public loc_4447aa
public loc_4447ac
public loc_4447e5
public loc_4447f1
public loc_444800
.text segment byte public use32 'CODE'
_ZN9CGangWars17TellGangMembersToEi:
push -1
push offset _eh_handler_444530
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 070h
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov eax, dword ptr [edx + 8]
test eax, eax
mov dword ptr [esp], edx
je near ptr loc_444800
push ebx
mov ecx, eax
push esi
imul ecx, ecx, 07C4h
push edi
or ebx, 0FFFFFFFFh
jmp short loc_444574
loc_44456c:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
loc_444574:
mov esi, dword ptr [edx + 4]
dec eax
sub ecx, 07C4h
test byte ptr [esi + eax*1], 080h
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ecx
jne near ptr loc_4447f1
mov esi, dword ptr [edx]
add esi, ecx
je near ptr loc_4447f1
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4447f1
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl near ptr loc_4447f1
cmp eax, 010h
jg near ptr loc_4447f1
cmp eax, 8
je near ptr loc_4447f1
mov eax, dword ptr [esp + 08Ch]
sub eax, 0
je near ptr loc_444772
dec eax
jne near ptr loc_4447f1
mov eax, dword ptr [esi + 046Ch]
mov edi, 0100h
db 085h,0F8h ; test eax, edi
je near ptr loc_4446f1
mov ecx, dword ptr [esi + 058Ch]
push esi
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_444678
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 084h], 2
je short loc_444638
mov ecx, dword ptr [esi + 058Ch]
push 041200000h
push 0
push ecx
mov ecx, eax
call near ptr _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
jmp short loc_44463a
loc_444638:
xor eax, eax
loc_44463a:
push 0
push eax
push 3
lea ecx, [esp + 028h]
mov dword ptr [esp + 090h], ebx
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 020h]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 08Ch], 3
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 01Ch]
jmp near ptr loc_4447e5
loc_444678:
test dword ptr [esi + 046Ch], edi
je short loc_4446f1
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 084h], 4
je short loc_4446b1
mov ecx, dword ptr [esi + 058Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_4446b3
loc_4446b1:
xor eax, eax
loc_4446b3:
push 0
push eax
push 3
lea ecx, [esp + 040h]
mov dword ptr [esp + 090h], ebx
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 038h]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 08Ch], 5
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 034h]
jmp near ptr loc_4447e5
loc_4446f1:
push 038h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 018h], edi
test edi, edi
mov dword ptr [esp + 084h], 6
je short loc_444735
mov eax, dword ptr ds:[unk_86fcb0]
push eax
push 1
push 01388h
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, edi
call near ptr CTask_8700D4__constructor
jmp short loc_444737
loc_444735:
xor eax, eax
loc_444737:
push 0
push eax
push 3
lea ecx, [esp + 058h]
mov dword ptr [esp + 090h], ebx
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 050h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 08Ch], 7
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 04Ch]
jmp short loc_4447e5
loc_444772:
push ebx
call near ptr _Z13FindPlayerPedi
push 038h
mov edi, eax
call near ptr _ZN5CTasknwEj
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 084h], 0
je short loc_4447aa
push 2
push 0
push 0
push 0
push ebx
push edi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_4447ac
loc_4447aa:
xor eax, eax
loc_4447ac:
push 0
push eax
push 3
lea ecx, [esp + 070h]
mov dword ptr [esp + 090h], ebx
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 068h]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 08Ch], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 064h]
loc_4447e5:
mov dword ptr [esp + 084h], ebx
call near ptr _ZN19CEventScriptCommandD2Ev
loc_4447f1:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne near ptr loc_44456c
pop edi
pop esi
pop ebx
loc_444800:
mov ecx, dword ptr [esp + 070h]
mov dword ptr fs:[0], ecx
add esp, 07Ch
ret
db 0BAh
.text ends
end
