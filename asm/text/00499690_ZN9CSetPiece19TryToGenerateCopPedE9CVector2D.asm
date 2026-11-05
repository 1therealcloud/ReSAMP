.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPednwEj:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CCopPedC2E8eCopType:near
extern _eh_handler_499690:near
extern unk_858c20:byte
public _ZN9CSetPiece19TryToGenerateCopPedE9CVector2D
public loc_4996fa
public loc_499746
public loc_499789
.text segment byte public use32 'CODE'
_ZN9CSetPiece19TryToGenerateCopPedE9CVector2D:
push -1
push offset _eh_handler_499690
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 040h
mov eax, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 054h]
push esi
xor esi, esi
push esi
push esi
push 1
push esi
push esi
push esi
push 1
lea edx, [esp + 020h]
push edx
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 038h]
push eax
mov dword ptr [esp + 034h], ecx
lea ecx, [esp + 030h]
push 0C47A0000h
push ecx
mov dword ptr [esp + 040h], 0447A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_4996fa
fld dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858c20]
fstp dword ptr [esp + 014h]
loc_4996fa:
push esi
push esi
push 1
push 1
push esi
push esi
push 010h
lea edx, [esp + 070h]
push edx
push esi
lea eax, [esp + 030h]
push 03F19999Ah
push eax
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 054h], si
jne short loc_499789
push 07C4h
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, esi
mov dword ptr [esp + 04Ch], esi
je short loc_499746
push esi
mov ecx, eax
call near ptr _ZN7CCopPedC2E8eCopType
mov esi, eax
loc_499746:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 030h], edx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 034h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 014h]
push esi
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov dword ptr [edx + 038h], eax
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 040h]
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret 8
loc_499789:
mov ecx, dword ptr [esp + 044h]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret 8
db 090h,090h,090h
.text ends
end
