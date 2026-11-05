.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern fZero:byte
public _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
public loc_569714
public loc_569722
public loc_56972c
public loc_569733
public loc_569741
.text segment byte public use32 'CODE'
_ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
push 0
push 0
push 0
push 0
push 0
push 0
push 1
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 058h]
push eax
mov dword ptr [esp + 024h], ecx
lea ecx, [esp + 02Ch]
push ecx
mov dword ptr [esp + 02Ch], edx
lea edx, [esp + 024h]
push 0C47A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
mov eax, dword ptr [esp + 048h]
jne short loc_56972c
test eax, eax
je short loc_569714
mov byte ptr [eax], 0
loc_569714:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
je short loc_569722
mov dword ptr [eax], 0
loc_569722:
fld dword ptr ds:[fZero]
add esp, 038h
ret
loc_56972c:
test eax, eax
je short loc_569733
mov byte ptr [eax], 1
loc_569733:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
je short loc_569741
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax], ecx
loc_569741:
fld dword ptr [esp + 014h]
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
