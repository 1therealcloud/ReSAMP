.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aInvalidCombina:byte
public _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
public loc_7f24a3
public loc_7f24d1
public loc_7f2535
.text segment byte public use32 'CODE'
_Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:
mov eax, dword ptr [esp + 0Ch]
sub esp, 8
push esi
xor esi, esi
sub eax, esi
je near ptr loc_7f2535
dec eax
je short loc_7f24d1
dec eax
je short loc_7f24a3
push offset aInvalidCombina
push 080000003h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
xor eax, eax
add esp, 0Ch
mov ecx, dword ptr [eax + 0Ch]
pop esi
and ecx, 0FFFDFFFFh
mov dword ptr [eax + 0Ch], ecx
add esp, 8
ret
loc_7f24a3:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
pop esi
fld dword ptr [eax + 030h]
fadd dword ptr [ecx]
fstp dword ptr [eax + 030h]
fld dword ptr [ecx + 4]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
fld dword ptr [ecx + 8]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
and dword ptr [eax + 0Ch], 0FFFDFFFFh
add esp, 8
ret
loc_7f24d1:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
pop esi
fld dword ptr [eax + 020h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
and dword ptr [eax + 0Ch], 0FFFDFFFFh
add esp, 8
ret
loc_7f2535:
mov eax, dword ptr [esp + 010h]
mov ecx, 03F800000h
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax], ecx
mov ecx, dword ptr [eax + 0Ch]
or ecx, 020003h
mov dword ptr [eax + 010h], esi
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 024h], esi
mov dword ptr [eax + 020h], esi
mov dword ptr [eax + 018h], esi
mov dword ptr [eax + 038h], esi
mov dword ptr [eax + 034h], esi
mov dword ptr [eax + 030h], esi
mov edx, dword ptr [ecx]
pop esi
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 034h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 038h], ecx
mov ecx, dword ptr [eax + 0Ch]
and ecx, 0FFFDFFFFh
mov dword ptr [eax + 0Ch], ecx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
