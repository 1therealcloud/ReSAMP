.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern unk_858ca0:byte
public _ZN11CTheScripts21DrawDebugAngledSquareEffffffff
.text segment byte public use32 'CODE'
_ZN11CTheScripts21DrawDebugAngledSquareEffffffff:
sub esp, 05Ch
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 064h]
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea edx, [esp + 07Ch]
push edx
mov dword ptr [esp + 020h], eax
lea eax, [esp + 050h]
push eax
mov dword ptr [esp + 028h], ecx
lea ecx, [esp + 024h]
push 0447A0000h
push ecx
mov dword ptr [esp + 034h], 0C47A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 064h]
mov edx, dword ptr [esp + 094h]
fadd dword ptr ds:[unk_858ca0]
mov eax, dword ptr [esp + 098h]
push 0
push 0
fstp dword ptr [esp + 03Ch]
push 1
push 0
push 0
push 0
push 1
lea ecx, [esp + 0A8h]
push ecx
mov dword ptr [esp + 058h], edx
lea edx, [esp + 07Ch]
push edx
mov dword ptr [esp + 060h], eax
lea eax, [esp + 05Ch]
push 0447A0000h
push eax
mov dword ptr [esp + 06Ch], 0C47A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 0C8h]
fadd dword ptr ds:[unk_858ca0]
mov edx, dword ptr [esp + 0CCh]
add esp, 058h
push 0
fstp dword ptr [esp + 018h]
push 0
push 1
push 0
push 0
push 0
push 1
lea eax, [esp + 07Ch]
push eax
mov dword ptr [esp + 038h], ecx
lea ecx, [esp + 050h]
push ecx
mov dword ptr [esp + 040h], edx
lea edx, [esp + 03Ch]
push 0447A0000h
push edx
mov dword ptr [esp + 04Ch], 0C47A0000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 064h]
fadd dword ptr ds:[unk_858ca0]
mov eax, dword ptr [esp + 0A4h]
mov ecx, dword ptr [esp + 0A8h]
push 0
push 0
fstp dword ptr [esp + 054h]
push 1
push 0
push 0
mov dword ptr [esp + 064h], eax
mov dword ptr [esp + 068h], ecx
mov dword ptr [esp + 06Ch], 0C47A0000h
push 0
push 1
lea edx, [esp + 0A8h]
push edx
lea eax, [esp + 07Ch]
push eax
lea ecx, [esp + 074h]
push 0447A0000h
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 058h
add esp, 05Ch
ret
db 090h,090h
.text ends
end
