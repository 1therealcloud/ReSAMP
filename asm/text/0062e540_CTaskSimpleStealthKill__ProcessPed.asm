.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fMinusOne:byte
extern sub_6296d0:near
extern unk_86d630:byte
extern unk_86d634:byte
extern unk_86d638:byte
public CTaskSimpleStealthKill__ProcessPed
public loc_62e578
public loc_62e592
public loc_62e5a6
public loc_62e5b5
public loc_62e5b8
public loc_62e625
public loc_62e64d
public loc_62e667
public loc_62e678
public loc_62e6a0
public loc_62e6a2
public loc_62e6ac
.text segment byte public use32 'CODE'
CTaskSimpleStealthKill__ProcessPed:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, al
jne near ptr loc_62e6ac
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_62e6ac
mov eax, dword ptr [esi + 018h]
test eax, eax
push edi
mov edi, dword ptr [esp + 018h]
jne short loc_62e592
mov al, byte ptr [esi + 8]
test al, al
jne short loc_62e578
push 038h
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
loc_62e578:
push edi
mov ecx, esi
call near ptr sub_6296d0
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_62e592
mov al, byte ptr [esi + 015h]
test al, al
jne near ptr loc_62e6a2
loc_62e592:
or dword ptr [edi + 0528h], 8
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_62e5a6
lea ecx, [edi + 4]
loc_62e5a6:
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_62e5b5
lea eax, [edx + 030h]
jmp short loc_62e5b8
loc_62e5b5:
add eax, 4
loc_62e5b8:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 8]
mov al, byte ptr [esi + 8]
test al, al
fsub dword ptr [ecx + 8]
je near ptr loc_62e667
fld st(0)
fmulp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fsub dword ptr ds:[unk_86d630]
fld st(0)
fabs
fcomp dword ptr ds:[unk_86d634]
fnstsw ax
test ah, 041h
jne short loc_62e64d
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86d638]
fstp dword ptr [esp + 018h]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_62e625
fstp st(0)
fld dword ptr [esp + 018h]
loc_62e625:
fstp dword ptr [edi + 04DCh]
mov dword ptr [edi + 04D8h], 0
xor al, al
fchs
fld dword ptr [esp + 0Ch]
fpatan
fstp dword ptr [edi + 055Ch]
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62e64d:
fstp st(0)
xor al, al
fchs
fld dword ptr [esp + 0Ch]
fpatan
fstp dword ptr [edi + 055Ch]
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62e667:
mov esi, dword ptr [esi + 018h]
fstp st(0)
test esi, esi
je short loc_62e678
cmp word ptr [esi + 02Ch], 015Dh
jne short loc_62e6a0
loc_62e678:
fmul dword ptr ds:[fMinusOne]
xor al, al
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[fMinusOne]
fxch st(1)
fchs
fxch st(1)
fpatan
fstp dword ptr [edi + 055Ch]
pop edi
pop esi
add esp, 0Ch
ret 4
loc_62e6a0:
fstp st(0)
loc_62e6a2:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
loc_62e6ac:
mov al, 1
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
