.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern fZero:byte
extern unk_8d37d4:byte
extern unk_8d37e4:byte
extern unk_c21188:byte
extern unk_c21214:byte
extern unk_c212a0:byte
extern unk_c2132c:byte
extern unk_c213b8:byte
extern unk_c228e4:byte
extern unk_c228e8:byte
public sub_6ea9f0
public loc_6eaa58
public loc_6eaa7e
public loc_6eaa82
public loc_6eaaa1
public loc_6eaac4
public loc_6eaae7
public loc_6eaaf8
public loc_6eab3e
.text segment byte public use32 'CODE'
sub_6ea9f0:
mov al, byte ptr ds:[unk_8d37d4]
sub esp, 020h
test al, al
je near ptr loc_6eab3e
cmp dword ptr ds:[unk_c228e4], 046h
jge near ptr loc_6eab3e
lea eax, [esp + 014h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fild dword ptr [esp + 030h]
lea ecx, [esp + 014h]
push ecx
fstp dword ptr [esp + 010h]
lea edx, [esp + 014h]
fild dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 010h]
push edx
lea eax, [esp + 020h]
push eax
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
push 0
push ecx
push edx
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 020h
test al, al
jne short loc_6eaa58
fld dword ptr ds:[fZero]
jmp short loc_6eaa82
loc_6eaa58:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6eaa7e
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6eab3e
loc_6eaa7e:
fld dword ptr [esp + 010h]
loc_6eaa82:
fld dword ptr ds:[unk_8d37e4]
push esi
fadd st(0), st(1)
xor esi, esi
fcomp dword ptr [esp + 020h]
xor edx, edx
xor ecx, ecx
fnstsw ax
test ah, 041h
jne short loc_6eaaa1
mov esi, 1
loc_6eaaa1:
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 1
jne short loc_6eaac4
fild dword ptr [esp + 030h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_6eaac4
mov edx, 1
loc_6eaac4:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_6eaae7
fild dword ptr [esp + 034h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne short loc_6eaae7
mov ecx, 1
loc_6eaae7:
add ecx, edx
add ecx, esi
cmp ecx, 3
pop esi
jne short loc_6eaaf8
mov byte ptr ds:[unk_c228e8], 1
loc_6eaaf8:
mov eax, dword ptr ds:[unk_c228e4]
mov cx, word ptr [esp + 024h]
mov dx, word ptr [esp + 028h]
mov word ptr [eax*2 + unk_c21188], cx
mov cx, word ptr [esp + 02Ch]
mov word ptr [eax*2 + unk_c21214], dx
mov dx, word ptr [esp + 030h]
mov word ptr [eax*2 + unk_c212a0], cx
mov word ptr [eax*2 + unk_c2132c], dx
fstp dword ptr [eax*4 + unk_c213b8]
inc eax
mov dword ptr ds:[unk_c228e4], eax
loc_6eab3e:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
