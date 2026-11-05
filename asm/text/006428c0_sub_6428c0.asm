.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _RtQuatRotate:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern random:near
extern randomf:near
extern sub_642760:near
extern unk_859a44:byte
extern unk_86ebc8:byte
extern unk_86ebd4:byte
public sub_6428c0
public loc_64292a
public loc_642933
public loc_642964
public loc_64299c
public loc_64299e
public loc_6429cf
public loc_6429e6
public loc_6429f2
public loc_642a0b
public loc_642a22
public loc_642a34
public loc_642a8a
public loc_642a94
public loc_642aa2
public loc_642aad
public loc_642ab7
public loc_642ad6
.text segment byte public use32 'CODE'
sub_6428c0:
push ecx
push ebx
mov bl, byte ptr [esp + 010h]
test bl, bl
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 010h], 0
je near ptr loc_64299e
test byte ptr [esi + 05Ch], 1
jne short loc_642964
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_64299c
push 03E8h
xor edi, edi
push edi
call near ptr random
add esp, 8
cmp eax, 03E3h
jle near ptr loc_64299c
cmp dword ptr [esi + 020h], -1
jne short loc_64292a
push ebp
mov ecx, esi
call near ptr sub_642760
mov eax, dword ptr [esi + 020h]
mov dword ptr [esi + 034h], eax
jmp short loc_642933
loc_64292a:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 034h], ecx
loc_642933:
push 3
push 1
call near ptr random
push 041000000h
push 040400000h
mov dword ptr [esi + 038h], eax
call near ptr randomf
fstp dword ptr [esi + 040h]
add esp, 010h
mov dword ptr [esi + 044h], edi
mov dword ptr [esi + 03Ch], edi
mov dword ptr [esp + 010h], 0
jmp short loc_64299e
loc_642964:
fld dword ptr [esi + 02Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fmul dword ptr ds:[_Pi]
mov ecx, dword ptr [esi + 034h]
sub edx, ecx
cmp edx, 01388h
fsin
fstp dword ptr [esp + 010h]
jbe short loc_64299e
push 03E8h
push 0
call near ptr random
add esp, 8
cmp eax, 03E3h
jle short loc_64299e
loc_64299c:
xor bl, bl
loc_64299e:
mov al, byte ptr [esi + 05Ch]
fld dword ptr [esi + 044h]
mov cl, byte ptr [esi + 05Ch]
xor al, bl
and al, 1
xor cl, al
mov al, cl
test al, 1
mov byte ptr [esi + 05Ch], cl
je short loc_6429f2
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6429cf
fld dword ptr [esi + 044h]
fadd dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esi + 044h]
loc_6429cf:
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6429e6
mov dword ptr [esi + 044h], 03F800000h
loc_6429e6:
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 03Ch]
fmul dword ptr [esi + 044h]
jmp short loc_642a34
loc_6429f2:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_642a0b
fld dword ptr [esi + 044h]
fsub dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esi + 044h]
loc_642a0b:
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_642a22
mov dword ptr [esi + 044h], 0
loc_642a22:
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 03Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [esi + 044h]
fmulp st(1), st(0)
loc_642a34:
fadd dword ptr [esi + 03Ch]
fstp dword ptr [esi + 03Ch]
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 5
jp near ptr loc_642ad6
fld dword ptr [esi + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_642ad6
fld dword ptr [esi + 040h]
mov eax, dword ptr [esi + 038h]
cmp eax, 1
fmul dword ptr [esi + 03Ch]
mov ecx, dword ptr [ebp + 0490h]
mov edi, dword ptr [ecx + 010h]
fstp dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 01Ch]
jl short loc_642aa2
mov eax, dword ptr [esi + 030h]
test eax, eax
push 1
jne short loc_642a8a
push ebx
jmp short loc_642a94
loc_642a8a:
fld dword ptr [esp + 020h]
push ecx
fchs
fstp dword ptr [esp]
loc_642a94:
push offset unk_86ebd4
push edi
call near ptr _RtQuatRotate
add esp, 010h
loc_642aa2:
cmp dword ptr [esi + 038h], 2
push 1
jne short loc_642aad
push ebx
jmp short loc_642ab7
loc_642aad:
fld dword ptr [esp + 020h]
push ecx
fchs
fstp dword ptr [esp]
loc_642ab7:
push offset unk_86ebc8
push edi
call near ptr _RtQuatRotate
mov eax, dword ptr [ebp + 0470h]
add esp, 010h
or eax, 04000h
mov dword ptr [ebp + 0470h], eax
loc_642ad6:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 0Ch
db 090h,090h
.text ends
end
