.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern _minusPi:byte
extern _rand:near
extern _twoPi:byte
extern dummy_404350:near
extern sub_5f3660:near
extern sub_5f3ac0:near
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c98:byte
extern unk_858cb0:byte
extern unk_858ef4:byte
extern unk_8d2e60:byte
extern vector_constructor_403D60:near
public sub_624b50
public loc_624b68
public loc_624b7a
public loc_624b86
public loc_624b89
public loc_624bd2
public loc_624be5
public loc_624c1e
public loc_624c51
public loc_624c5d
public loc_624c7e
public loc_624ca3
public loc_624cb8
public loc_624cd1
public loc_624cfb
public loc_624cfe
public loc_624d21
public loc_624d24
public loc_624d3d
public loc_624d40
public loc_624d79
public loc_624d91
.text segment byte public use32 'CODE'
sub_624b50:
sub esp, 040h
push edi
mov edi, ecx
mov edx, dword ptr [edi + 0Ch]
test edx, edx
jne short loc_624b68
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop edi
add esp, 040h
ret 4
loc_624b68:
push esi
mov esi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_624b7a
lea ecx, [esi + 4]
loc_624b7a:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_624b86
add eax, 030h
jmp short loc_624b89
loc_624b86:
lea eax, [edx + 4]
loc_624b89:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmulp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 04Ch]
fxch st(1)
fchs
fxch st(1)
fpatan
fsub dword ptr [esi + 0558h]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_624bd2
fsub dword ptr ds:[_twoPi]
jmp short loc_624be5
loc_624bd2:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_624be5
fadd dword ptr ds:[_twoPi]
loc_624be5:
fabs
fcomp dword ptr ds:[unk_8d2e60]
fnstsw ax
test ah, 041h
jne short loc_624c1e
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [edi + 01Ch]
add ecx, eax
pop esi
mov dword ptr [edi + 01Ch], ecx
xor ax, ax
pop edi
add esp, 040h
ret 4
loc_624c1e:
mov al, byte ptr [edx + 036h]
and al, 7
cmp al, 3
jne near ptr loc_624cd1
call near ptr _rand
fld dword ptr [esp + 04Ch]
fsub dword ptr [edi + 014h]
mov ecx, eax
and cl, 0Fh
neg cl
fcom dword ptr ds:[unk_858b1c]
sbb cl, cl
inc cl
fnstsw ax
test ah, 041h
jne short loc_624c5d
fstp st(0)
loc_624c51:
pop esi
mov ax, 3
pop edi
add esp, 040h
ret 4
loc_624c5d:
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 041h
jne short loc_624c7e
test cl, cl
je near ptr loc_624d91
pop esi
mov ax, 7
pop edi
add esp, 040h
ret 4
loc_624c7e:
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 5
jp short loc_624ca3
test cl, cl
je near ptr loc_624d91
pop esi
mov ax, 9
pop edi
add esp, 040h
ret 4
loc_624ca3:
call near ptr _rand
test al, 03Fh
jne short loc_624cb8
pop esi
mov ax, 8
pop edi
add esp, 040h
ret 4
loc_624cb8:
call near ptr _rand
test al, 03Fh
jne near ptr loc_624d91
pop esi
mov ax, 0Ah
pop edi
add esp, 040h
ret 4
loc_624cd1:
cmp al, 2
jne near ptr loc_624d79
push offset dummy_404350
push 4
push 0Ch
lea eax, [esp + 024h]
push eax
call near ptr vector_constructor_403D60
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_624cfb
add ecx, 030h
jmp short loc_624cfe
loc_624cfb:
lea ecx, [eax + 4]
loc_624cfe:
lea edx, [esp + 8]
push edx
lea edx, [esp + 01Ch]
push edx
push eax
mov eax, dword ptr [ecx + 8]
push eax
call near ptr sub_5f3660
mov eax, dword ptr [esi + 014h]
add esp, 010h
test eax, eax
je short loc_624d21
add eax, 030h
jmp short loc_624d24
loc_624d21:
lea eax, [esi + 4]
loc_624d24:
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call near ptr sub_5f3ac0
mov ecx, dword ptr [esi + 014h]
add esp, 8
test ecx, ecx
je short loc_624d3d
add ecx, 030h
jmp short loc_624d40
loc_624d3d:
lea ecx, [esi + 4]
loc_624d40:
lea edx, [eax + eax*2]
fld dword ptr [esp + edx*4 + 020h]
lea edx, [esp + edx*4 + 018h]
fmul dword ptr [ecx + 8]
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + eax*4 + 8]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
jne short loc_624d91
pop esi
mov ax, 3
pop edi
add esp, 040h
ret 4
loc_624d79:
fld dword ptr [esp + 04Ch]
fsub dword ptr [edi + 014h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
je near ptr loc_624c51
loc_624d91:
pop esi
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop edi
add esp, 040h
ret 4
db 090h,090h,090h
.text ends
end
