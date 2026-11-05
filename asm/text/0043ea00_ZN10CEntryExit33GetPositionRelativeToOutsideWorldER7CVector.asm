.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _ZN10CEntryExit33GetPositionRelativeToOutsideWorldER7CVector
public loc_43ea2f
public loc_43ea87
.text segment byte public use32 'CODE'
_ZN10CEntryExit33GetPositionRelativeToOutsideWorldER7CVector:
sub esp, 0Ch
fld dword ptr [ecx + 010h]
mov eax, dword ptr [ecx + 018h]
fadd dword ptr [ecx + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [ecx + 038h]
test eax, eax
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
je short loc_43ea2f
mov ecx, eax
loc_43ea2f:
mov al, byte ptr [ecx + 032h]
test al, al
je short loc_43ea87
mov eax, dword ptr [esp + 010h]
fadd dword ptr [eax]
fst dword ptr [eax]
fld dword ptr [esp + 4]
fadd dword ptr [eax + 4]
fst dword ptr [eax + 4]
fld dword ptr [esp + 8]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 010h]
fstp dword ptr [eax + 8]
fld dword ptr [ecx + 020h]
fld dword ptr [ecx + 024h]
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 028h]
fstp dword ptr [esp + 8]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [eax]
fstp st(1)
fsub dword ptr [esp + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 8]
fstp dword ptr [eax + 8]
add esp, 0Ch
ret 4
loc_43ea87:
fstp st(0)
add esp, 0Ch
ret 4
db 090h
.text ends
end
