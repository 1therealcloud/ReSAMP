.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
public sub_6ea8a0
public loc_6ea911
public loc_6ea917
.text segment byte public use32 'CODE'
sub_6ea8a0:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [eax + 4]
mov ecx, dword ptr [eax]
push 0
push 0
push 1
push 0
push 0
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 05Ch]
push 0
fadd dword ptr [eax + 8]
push 1
lea edx, [esp + 064h]
push edx
lea eax, [esp + 02Ch]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 068h]
push eax
push ecx
fchs
mov dword ptr [esp + 028h], ecx
fstp dword ptr [esp]
lea ecx, [esp + 028h]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6ea917
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 014h]
test eax, eax
mov edx, dword ptr [esp + 040h]
fstp dword ptr [edx]
je short loc_6ea911
mov cl, byte ptr [esp + 02Fh]
mov dl, byte ptr [esp + 030h]
mov byte ptr [eax], cl
mov byte ptr [eax + 1], dl
loc_6ea911:
mov al, 1
add esp, 038h
ret
loc_6ea917:
xor al, al
add esp, 038h
ret
db 090h,090h,090h
.text ends
end
