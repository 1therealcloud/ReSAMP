.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern unk_858ca0:byte
public _ZN11CTheScripts13DrawDebugCubeEffffff
.text segment byte public use32 'CODE'
_ZN11CTheScripts13DrawDebugCubeEffffff:
sub esp, 060h
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 068h]
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea edx, [esp + 01Ch]
push edx
mov dword ptr [esp + 024h], eax
lea eax, [esp + 054h]
push eax
mov dword ptr [esp + 02Ch], ecx
lea ecx, [esp + 028h]
push 0447A0000h
push ecx
mov dword ptr [esp + 038h], 0C47A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 068h]
mov edx, dword ptr [esp + 098h]
fadd dword ptr ds:[unk_858ca0]
mov eax, dword ptr [esp + 094h]
push 0
push 0
fstp dword ptr [esp + 040h]
push 1
push 0
push 0
push 0
push 1
lea ecx, [esp + 048h]
push ecx
mov dword ptr [esp + 05Ch], edx
lea edx, [esp + 080h]
push edx
mov dword ptr [esp + 064h], eax
lea eax, [esp + 060h]
push 0447A0000h
push eax
mov dword ptr [esp + 070h], 0C47A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 094h]
mov ecx, dword ptr [esp + 0C4h]
fadd dword ptr ds:[unk_858ca0]
mov edx, dword ptr [esp + 0C8h]
add esp, 058h
push 0
fstp dword ptr [esp + 01Ch]
push 0
push 1
push 0
push 0
push 0
push 1
lea eax, [esp + 01Ch]
push eax
mov dword ptr [esp + 03Ch], ecx
lea ecx, [esp + 054h]
push ecx
mov dword ptr [esp + 044h], edx
lea edx, [esp + 040h]
push 0447A0000h
push edx
mov dword ptr [esp + 050h], 0C47A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 068h]
fadd dword ptr ds:[unk_858ca0]
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 09Ch]
push 0
push 0
fstp dword ptr [esp + 058h]
push 1
push 0
push 0
mov dword ptr [esp + 068h], eax
mov dword ptr [esp + 06Ch], ecx
mov dword ptr [esp + 070h], 0C47A0000h
push 0
push 1
lea edx, [esp + 048h]
push edx
lea eax, [esp + 080h]
push eax
lea ecx, [esp + 078h]
push 0447A0000h
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 058h
add esp, 060h
ret
db 090h,090h
.text ends
end
