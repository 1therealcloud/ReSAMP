.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
public _sub_605420
public loc_605434
public loc_605437
public loc_605459
public loc_60545c
public loc_6054bd
public loc_605501
public loc_605504
public loc_60553e
.text segment byte public use32 'CODE'
_sub_605420:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_605434
add eax, 030h
jmp short loc_605437
loc_605434:
lea eax, [esi + 4]
loc_605437:
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_605459
add eax, 030h
jmp short loc_60545c
loc_605459:
lea eax, [edx + 4]
loc_60545c:
fld dword ptr [esp + 4]
fsub dword ptr [eax]
fld dword ptr [esp + 8]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, dword ptr [eax + 014h]
fld dword ptr [esi + 024h]
fld dword ptr [ecx + 0C0h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
fsubp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_6054bd
xor al, al
pop esi
add esp, 018h
ret 4
loc_6054bd:
mov eax, dword ptr [edx + 014h]
fld dword ptr [esi + 024h]
fld st(0)
mov ecx, eax
test ecx, ecx
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
je short loc_605501
add ecx, 030h
jmp short loc_605504
loc_605501:
lea ecx, [edx + 4]
loc_605504:
fsub dword ptr [ecx]
fld dword ptr [esp + 8]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx + 8]
fmul dword ptr [eax + 018h]
fxch st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60553e
mov eax, 1
pop esi
add esp, 018h
ret 4
loc_60553e:
xor eax, eax
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
