.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern fOne:byte
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_86430c:byte
public sub_616920
public loc_6169a6
public loc_6169fe
public loc_616a02
public loc_616a15
public loc_616a32
.text segment byte public use32 'CODE'
sub_616920:
sub esp, 04Ch
push esi
mov esi, dword ptr [esp + 054h]
fld dword ptr [esi + 4]
mov eax, dword ptr [esi]
push 0
push 0
push 1
push 0
push 0
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 8]
mov edx, dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858b8c]
mov ecx, eax
push 1
push 1
mov dword ptr [esp + 028h], ecx
lea ecx, [esp + 070h]
push ecx
fstp dword ptr [esp + 040h]
fld dword ptr [esi + 8]
mov dword ptr [esp + 030h], edx
fsub dword ptr ds:[unk_858628]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 040h]
lea edx, [esp + 044h]
push edx
push ecx
mov dword ptr [esp + 03Ch], eax
fstp dword ptr [esp]
lea eax, [esp + 034h]
push eax
mov dword ptr [esp + 030h], 0C2C80000h
mov dword ptr [esp + 034h], 0C2C80000h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6169a6
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 4], ecx
loc_6169a6:
fld dword ptr [esp + 0Ch]
push 0
fadd dword ptr ds:[unk_858b1c]
push 0
push 1
push 0
fstp dword ptr [esp + 01Ch]
push 0
fld dword ptr [esp + 024h]
push 1
fadd dword ptr ds:[unk_858b1c]
push 1
lea edx, [esp + 070h]
push edx
fstp dword ptr [esp + 030h]
lea eax, [esp + 044h]
fld dword ptr [esi + 8]
push eax
fsub dword ptr ds:[unk_858628]
push ecx
lea ecx, [esp + 034h]
fstp dword ptr [esp]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6169fe
fld dword ptr [esp + 02Ch]
jmp short loc_616a02
loc_6169fe:
fld dword ptr [esp + 8]
loc_616a02:
fld dword ptr [esp + 4]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_616a15
fstp st(0)
fld dword ptr [esp + 4]
loc_616a15:
fcom dword ptr ds:[unk_86430c]
fnstsw ax
test ah, 041h
jne short loc_616a32
fadd dword ptr ds:[fOne]
mov al, 1
fstp dword ptr [esi + 8]
pop esi
add esp, 04Ch
ret
loc_616a32:
fstp st(0)
xor al, al
pop esi
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
