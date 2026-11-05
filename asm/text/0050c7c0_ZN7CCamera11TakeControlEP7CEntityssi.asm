.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN7CCamera11TakeControlEP7CEntityssi
public loc_50c7d9
public loc_50c7eb
public loc_50c81e
public loc_50c837
public loc_50c856
public loc_50c85f
public loc_50c879
public loc_50c8ab
.text segment byte public use32 'CODE'
_ZN7CCamera11TakeControlEP7CEntityssi:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
cmp ecx, 2
mov al, 1
jne short loc_50c7d9
cmp dword ptr [esi + 0B0h], 1
jne short loc_50c7d9
xor al, al
loc_50c7d9:
mov dl, byte ptr [esi + 0CF0h]
test dl, dl
jne short loc_50c7eb
test al, al
je near ptr loc_50c8ab
loc_50c7eb:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
test ebp, ebp
push edi
mov dword ptr [esi + 0B0h], ecx
jne short loc_50c837
push ebp
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_50c81e
push ebp
push -1
call near ptr _Z17FindPlayerVehicleib
mov ebx, dword ptr [esp + 020h]
add esp, 8
mov ebp, eax
jmp short loc_50c85f
loc_50c81e:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov ebx, dword ptr [esp + 018h]
imul eax, eax, 0190h
mov ebp, dword ptr [eax + _ZN6CWorld7PlayersE]
jmp short loc_50c85f
loc_50c837:
mov ebx, dword ptr [esp + 018h]
test bx, bx
jne short loc_50c85f
mov ecx, dword ptr [esi + 0958h]
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_50c856
mov ebx, 4
jmp short loc_50c85f
loc_50c856:
cmp al, 2
jne short loc_50c85f
mov ebx, 012h
loc_50c85f:
mov ecx, dword ptr [esi + 0958h]
test ecx, ecx
lea edi, [esi + 0958h]
mov byte ptr [esi + 02Ch], 0
je short loc_50c879
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_50c879:
push edi
mov ecx, ebp
mov dword ptr [edi], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov dx, word ptr [esp + 01Ch]
push -1
mov word ptr [esi + 0C38h], bx
mov word ptr [esi + 0C3Ch], dx
mov byte ptr [esi + 02Bh], 0
mov byte ptr [esi + 032h], 1
call near ptr _Z13FindPlayerPedi
add esp, 4
pop edi
pop ebp
pop ebx
loc_50c8ab:
pop esi
ret 010h
db 090h
.text ends
end
