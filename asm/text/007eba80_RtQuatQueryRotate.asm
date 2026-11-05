.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rwSqrt:near
extern fOne:byte
extern fZero:byte
extern unk_858fe4:byte
extern unk_884410:byte
public _RtQuatQueryRotate
public loc_7ebaf8
public loc_7ebafe
public loc_7ebb4f
public loc_7ebb7a
.text segment byte public use32 'CODE'
_RtQuatQueryRotate:
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 014h]
push edi
test esi, esi
je near ptr loc_7ebb7a
mov edi, dword ptr [esp + 01Ch]
test edi, edi
je near ptr loc_7ebb7a
mov ebx, dword ptr [esp + 020h]
test ebx, ebx
je near ptr loc_7ebb7a
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld dword ptr [esi + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
push eax
call near ptr __rwSqrt
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
and eax, 04100h
jne short loc_7ebaf8
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 018h]
jmp short loc_7ebafe
loc_7ebaf8:
fld dword ptr ds:[fZero]
loc_7ebafe:
fld dword ptr [esp + 018h]
fld dword ptr [esi + 0Ch]
fpatan
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
and eax, 04100h
mov eax, esi
jne short loc_7ebb4f
fchs
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [edi]
fld dword ptr [esi + 4]
fmul st(0), st(1)
fstp dword ptr [edi + 4]
fld dword ptr [esi + 8]
fmul st(0), st(1)
fstp dword ptr [edi + 8]
pop edi
pop esi
fstp st(0)
fld dword ptr ds:[_Pi]
fsub dword ptr [esp + 010h]
fmul dword ptr ds:[unk_884410]
fstp dword ptr [ebx]
pop ebx
add esp, 8
ret
loc_7ebb4f:
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [edi]
fld dword ptr [esi + 4]
fmul st(0), st(1)
fstp dword ptr [edi + 4]
fld dword ptr [esi + 8]
fmul st(0), st(1)
fstp dword ptr [edi + 8]
pop edi
pop esi
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_884410]
fstp dword ptr [ebx]
pop ebx
add esp, 8
ret
loc_7ebb7a:
push 080000016h
mov dword ptr [esp + 010h], 0195h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
