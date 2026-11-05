.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _printf:near
extern aThereIsNoMapBe:byte
extern g_blendDist_:byte
public _ZN6CWorld19FindRoofZFor3DCoordEfffPb
public loc_5697d2
public loc_5697df
public loc_5697e6
.text segment byte public use32 'CODE'
_ZN6CWorld19FindRoofZFor3DCoordEfffPb:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
push 0
push 0
push 1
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
push 0447A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
mov eax, dword ptr [esp + 048h]
jne short loc_5697df
test eax, eax
jne short loc_5697d2
fld dword ptr [esp + 8]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fstp qword ptr [esp + 8]
fld dword ptr [esp + 018h]
fstp qword ptr [esp]
push offset aThereIsNoMapBe
call near ptr _printf
fld dword ptr ds:[g_blendDist_]
add esp, 01Ch
add esp, 038h
ret
loc_5697d2:
mov byte ptr [eax], 0
fld dword ptr ds:[g_blendDist_]
add esp, 038h
ret
loc_5697df:
test eax, eax
je short loc_5697e6
mov byte ptr [eax], 1
loc_5697e6:
fld dword ptr [esp + 014h]
add esp, 038h
ret
db 090h,090h
.text ends
end
