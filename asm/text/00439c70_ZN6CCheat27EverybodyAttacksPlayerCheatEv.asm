.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN13CAcquaintance17SetAsAcquaintanceEij:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV25CEventAcquaintancePedHate:byte
extern _eh_handler_439c70:near
extern unk_96913f:byte
public _ZN6CCheat27EverybodyAttacksPlayerCheatEv
public loc_439cc0
public loc_439d58
public loc_439d62
public loc_439d64
.text segment byte public use32 'CODE'
_ZN6CCheat27EverybodyAttacksPlayerCheatEv:
mov eax, dword ptr fs:[0]
mov dl, byte ptr ds:[unk_96913f]
push -1
push offset _eh_handler_439c70
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_96913f], al
je near ptr loc_439d64
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_439d62
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 07C4h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_439cc0:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js near ptr loc_439d58
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_439d58
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_439d58
push 0
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 4
lea ecx, [esi + 04E0h]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esp + 014h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov dword ptr [esp + 010h], offset _ZTV25CEventAcquaintancePedHate
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 038h], 0
mov word ptr [esp + 026h], 03E8h
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 030h], 0FFFFFFFFh
mov dword ptr [esp + 010h], offset _ZTV25CEventAcquaintancePedHate
call near ptr _ZN21CEventAcquaintancePedD2Ev
loc_439d58:
test edi, edi
jne near ptr loc_439cc0
pop esi
pop ebp
loc_439d62:
pop edi
pop ebx
loc_439d64:
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
