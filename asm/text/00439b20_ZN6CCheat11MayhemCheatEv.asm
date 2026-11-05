.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN13CAcquaintance17SetAsAcquaintanceEij:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZN8CPedType24SetPedTypeAsAcquaintanceEiij:near
extern _ZNK11CPedScanner20GetClosestPedInRangeEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV25CEventAcquaintancePedHate:byte
extern _eh_handler_439b20:near
extern unk_96913e:byte
public _ZN6CCheat11MayhemCheatEv
public loc_439b58
public loc_439b90
public loc_439bd0
public loc_439c4a
public loc_439c52
public loc_439c5b
public loc_439c5e
.text segment byte public use32 'CODE'
_ZN6CCheat11MayhemCheatEv:
mov eax, dword ptr fs:[0]
mov dl, byte ptr ds:[unk_96913e]
push -1
push offset _eh_handler_439b20
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_96913e], al
je near ptr loc_439c5e
push ebx
push ebp
push esi
mov esi, 4
loc_439b58:
push 0FFFFFh
push esi
push 4
call near ptr _ZN8CPedType24SetPedTypeAsAcquaintanceEiij
add esp, 0Ch
inc esi
cmp esi, 016h
jle short loc_439b58
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ebx, dword ptr [ebp + 8]
test ebx, ebx
mov dword ptr [esp + 0Ch], ebp
je near ptr loc_439c5b
mov esi, ebx
imul esi, esi, 07C4h
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_439b90:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [ebx + eax*1 - 1]
dec ebx
sub esi, 07C4h
test cl, cl
mov dword ptr [esp + 014h], esi
js near ptr loc_439c52
mov edi, dword ptr [ebp]
add edi, esi
je near ptr loc_439c52
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_439c52
mov esi, 4
lea ebp, [edi + 04E0h]
nop
loc_439bd0:
push esi
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
push eax
push 4
mov ecx, ebp
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
inc esi
cmp esi, 016h
jle short loc_439bd0
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 0124h]
call near ptr _ZNK11CPedScanner20GetClosestPedInRangeEv
test eax, eax
je short loc_439c4a
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset _ZTV25CEventAcquaintancePedHate
mov dword ptr [esp + 018h], esi
mov edi, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 01Ch]
push ecx
lea ecx, [edi + 068h]
mov dword ptr [esp + 040h], 0
mov word ptr [esp + 02Eh], 03E8h
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 018h]
mov dword ptr [esp + 038h], 0FFFFFFFFh
mov dword ptr [esp + 018h], esi
call near ptr _ZN21CEventAcquaintancePedD2Ev
loc_439c4a:
mov ebp, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
loc_439c52:
test ebx, ebx
jne near ptr loc_439b90
pop edi
loc_439c5b:
pop esi
pop ebp
pop ebx
loc_439c5e:
mov ecx, dword ptr [esp + 020h]
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret
db 090h,090h,090h
.text ends
end
