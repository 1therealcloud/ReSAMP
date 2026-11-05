.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859060:byte
extern unk_8830b8:byte
public sub_7d1870
public loc_7d1ad9
.text segment byte public use32 'CODE'
sub_7d1870:
push ecx
mov eax, dword ptr [esp + 8]
test eax, eax
je near ptr loc_7d1ad9
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je near ptr loc_7d1ad9
fld qword ptr [esp + 010h]
fstp dword ptr [ecx + 080h]
fld qword ptr [esp + 018h]
fstp dword ptr [ecx + 084h]
fld qword ptr [esp + 020h]
fstp dword ptr [ecx + 088h]
fld qword ptr [esp + 028h]
fstp dword ptr [ecx + 08Ch]
fld qword ptr [esp + 030h]
fstp dword ptr [ecx + 090h]
fld qword ptr [esp + 038h]
fstp dword ptr [ecx + 094h]
fld qword ptr [esp + 040h]
fstp dword ptr [ecx + 098h]
fld qword ptr [esp + 048h]
fstp dword ptr [ecx + 09Ch]
fld qword ptr [esp + 010h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
db 0DBh,05Ch,024h,00h ; fistp dword ptr [esp]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 018h]
fmul qword ptr ds:[unk_8830b8]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov dword ptr [ecx + 0100h], eax
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 020h]
fmul qword ptr ds:[unk_8830b8]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 0104h], edx
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 028h]
fmul qword ptr ds:[unk_8830b8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 0108h], eax
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 030h]
fmul qword ptr ds:[unk_8830b8]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 010Ch], edx
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 038h]
fmul qword ptr ds:[unk_8830b8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 0110h], eax
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 040h]
fmul qword ptr ds:[unk_8830b8]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 0114h], edx
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
fld qword ptr [esp + 048h]
fmul qword ptr ds:[unk_8830b8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 0118h], eax
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 010h]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Ch]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 8]
mov dword ptr [ecx + 011Ch], edx
or al, 4
mov dword ptr [ecx + 8], eax
loc_7d1ad9:
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
