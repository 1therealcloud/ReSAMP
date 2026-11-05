.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern g_blendDist_:byte
public _ZN6CWorld19FindGroundZForCoordEff
public loc_5696b3
.text segment byte public use32 'CODE'
_ZN6CWorld19FindGroundZForCoordEff:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea edx, [esp + 058h]
push edx
mov dword ptr [esp + 020h], eax
lea eax, [esp + 02Ch]
push eax
mov dword ptr [esp + 028h], ecx
lea ecx, [esp + 024h]
push 0C47A0000h
push ecx
mov dword ptr [esp + 034h], 0447A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
jne short loc_5696b3
fld dword ptr ds:[g_blendDist_]
add esp, 038h
ret
loc_5696b3:
fld dword ptr [esp + 014h]
add esp, 038h
ret
db 090h,090h,090h,090h,090h
.text ends
end
