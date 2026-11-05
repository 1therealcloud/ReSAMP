.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern fZero:byte
public sub_566da0
public loc_566dd0
public loc_566e1d
public loc_566e26
public loc_566e4a
public loc_566e57
public loc_566e89
public loc_566ec5
public loc_566ec7
public loc_566ed5
.text segment byte public use32 'CODE'
sub_566da0:
sub esp, 8
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [ebp + 8]
xor eax, eax
test edi, edi
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 8], 0461C3F9Ah
je near ptr loc_566ed5
push ebx
mov ebx, edi
push esi
imul ebx, ebx, 07C4h
mov edi, edi
loc_566dd0:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebx, 07C4h
test cl, cl
js near ptr loc_566ec7
mov esi, dword ptr [ebp]
add esi, ebx
je near ptr loc_566ec7
cmp byte ptr [esi + 0484h], 1
jne near ptr loc_566ec7
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_566ec7
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_566e1d
cmp eax, 010h
jle short loc_566e26
loc_566e1d:
cmp eax, 4
jne near ptr loc_566ec7
loc_566e26:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_566e4a
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0390h
je near ptr loc_566ec7
loc_566e4a:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_566e57
lea eax, [esi + 4]
loc_566e57:
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_566ec5
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_566e89
lea eax, [esi + 4]
loc_566e89:
fld dword ptr [esp + 028h]
fsub dword ptr [eax]
fld dword ptr [esp + 02Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 030h]
fsub dword ptr [eax + 8]
fmul dword ptr [ecx + 018h]
fxch st(1)
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_566ec5
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], esi
jmp short loc_566ec7
loc_566ec5:
fstp st(0)
loc_566ec7:
test edi, edi
jne near ptr loc_566dd0
mov eax, dword ptr [esp + 014h]
pop esi
pop ebx
loc_566ed5:
pop edi
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
