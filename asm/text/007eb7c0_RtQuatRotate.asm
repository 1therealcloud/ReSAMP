.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aInvalidCombina:byte
extern unk_8631d4:byte
public _RtQuatRotate
public loc_7eb822
public loc_7eb911
public loc_7eba02
public loc_7eba48
.text segment byte public use32 'CODE'
_RtQuatRotate:
sub esp, 020h
push esi
mov esi, dword ptr [esp + 028h]
test esi, esi
je near ptr loc_7eba48
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je near ptr loc_7eba48
mov eax, dword ptr [esp + 034h]
sub eax, 0
je near ptr loc_7eba02
dec eax
je near ptr loc_7eb911
dec eax
je short loc_7eb822
push offset aInvalidCombina
push 080000003h
mov dword ptr [esp + 0Ch], 0195h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 020h
ret
loc_7eb822:
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_8631d4]
mov edx, esi
push ecx
fld st(0)
fsin
mov eax, dword ptr [edx]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [edx + 8]
mov dword ptr [esp + 010h], eax
lea eax, [esp + 018h]
mov edx, dword ptr [edx + 0Ch]
push eax
mov dword ptr [esp + 018h], edx
fstp dword ptr [esp + 038h]
fcos
fstp dword ptr [esp + 028h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
fmul st(0), st(3)
add esp, 8
fld dword ptr [esp + 4]
fmul st(0), st(5)
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
faddp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 0Ch]
fmul st(0), st(2)
fld st(1)
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
fld st(3)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fstp dword ptr [esi]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
fmul st(0), st(4)
fsubp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 020h]
mov eax, esi
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fld dword ptr [esp + 8]
fmul st(0), st(3)
fxch st(2)
fmul dword ptr [esp + 4]
fsubp st(2), st(0)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fstp dword ptr [esi + 8]
pop esi
fstp st(0)
add esp, 020h
ret
loc_7eb911:
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_8631d4]
mov edx, esi
push ecx
fld st(0)
fsin
mov eax, dword ptr [edx]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [edx + 8]
mov dword ptr [esp + 010h], eax
lea eax, [esp + 018h]
mov edx, dword ptr [edx + 0Ch]
push eax
mov dword ptr [esp + 018h], edx
fstp dword ptr [esp + 038h]
fcos
fstp dword ptr [esp + 028h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 018h]
fld st(2)
fmul dword ptr [esp + 010h]
add esp, 8
fld st(4)
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
fsubp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esi]
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
fld st(1)
fmul dword ptr [esp + 4]
fsubp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 020h]
mov eax, esi
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fxch st(1)
fmul dword ptr [esp + 4]
fld dword ptr [esp + 8]
fmul st(0), st(3)
fsubp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esi + 8]
pop esi
fstp st(0)
add esp, 020h
ret
loc_7eba02:
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_8631d4]
push ecx
push esi
fld st(0)
fsin
fstp dword ptr [esp + 038h]
fcos
fstp dword ptr [esi + 0Ch]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esi]
add esp, 8
mov eax, esi
fstp dword ptr [esi]
fld dword ptr [esi + 4]
fmul dword ptr [esp + 030h]
fstp dword ptr [esi + 4]
fld dword ptr [esi + 8]
fmul dword ptr [esp + 030h]
fstp dword ptr [esi + 8]
pop esi
add esp, 020h
ret
loc_7eba48:
push 080000016h
mov dword ptr [esp + 8], 0195h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
