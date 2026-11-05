.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern __ftol2:near
extern gFireManager:byte
extern unk_b71b68:byte
public CCreepingFire__TryToStartFireAtCoors
public loc_53a490
public loc_53a49f
public loc_53a4a9
public loc_53a4b1
public loc_53a567
.text segment byte public use32 'CODE'
CCreepingFire__TryToStartFireAtCoors:
fld dword ptr [esp + 4]
sub esp, 038h
push ebx
push esi
xor bl, bl
call near ptr __ftol2
fld dword ptr [esp + 048h]
mov esi, eax
and esi, 01Fh
call near ptr __ftol2
and eax, 01Fh
shl esi, 5
lea esi, [esi + eax*1 + unk_b71b68]
cmp byte ptr [esi], 0
jne near ptr loc_53a567
xor ecx, ecx
xor eax, eax
jmp short loc_53a490
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_53a490:
test byte ptr [eax + gFireManager], 1
jne short loc_53a49f
inc ecx
cmp ecx, 6
jge short loc_53a4b1
loc_53a49f:
add eax, 028h
cmp eax, 0960h
jl short loc_53a490
loc_53a4a9:
xor al, al
pop esi
pop ebx
add esp, 038h
ret
loc_53a4b1:
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 048h]
fsub dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 04Ch]
push 0
push 0
push 0
push 0
push 0
push 0
push 1
mov dword ptr [esp + 024h], eax
lea eax, [esp + 060h]
push eax
mov dword ptr [esp + 02Ch], ecx
lea ecx, [esp + 034h]
push ecx
push ecx
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp]
lea edx, [esp + 030h]
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_53a4a9
mov bl, byte ptr [esp + 058h]
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 01Ch]
test bl, bl
sete cl
mov dword ptr [esp + 010h], eax
mov byte ptr [esi], 6
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 014h]
push 04E20h
push 0
push 1
push 03F4CCCCDh
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah
test eax, eax
je near ptr loc_53a4a9
mov dl, byte ptr [eax]
and bl, 1
shl bl, 1
and dl, 0EDh
or bl, dl
mov byte ptr [eax], bl
mov al, 1
pop esi
pop ebx
add esp, 038h
ret
loc_53a567:
pop esi
mov al, bl
pop ebx
add esp, 038h
ret
db 090h
.text ends
end
