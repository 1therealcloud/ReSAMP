.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c0b37:near
extern sub_7c15ea:near
extern sub_7c1675:near
extern unk_881cc0:byte
extern unk_881cc8:byte
extern unk_881cd8:byte
public sub_7c19c9
public loc_7c1a0a
public loc_7c1a5f
public loc_7c1a73
public loc_7c1a87
public loc_7c1aa6
public loc_7c1ab7
public loc_7c1ad6
public loc_7c1af5
public loc_7c1b20
public loc_7c1bb9
public loc_7c1bc0
public loc_7c1bcf
.text segment byte public use32 'CODE'
sub_7c19c9:
push ebp
mov ebp, esp
sub esp, 040h
mov ecx, dword ptr [ebp + 01Ch]
xor eax, eax
push ebx
mov ebx, dword ptr [ebp + 014h]
push esi
xor esi, esi
cmp ecx, esi
setne al
xor edx, edx
push edi
mov edi, dword ptr [ebp + 018h]
shl eax, 1
cmp edi, esi
setne dl
or eax, edx
xor edx, edx
shl eax, 1
cmp ebx, esi
setne dl
or eax, edx
cmp eax, 7
db 0Fh,087h,01Dh,01h,00h,00h ; ja 0x7c1b20
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7c1bcf]
dd offset loc_7c1bcf
loc_7c1a0a:
fldz
fstp dword ptr [ebp - 8]
fldz
fstp dword ptr [ebp - 0Ch]
fldz
fstp dword ptr [ebp - 010h]
fldz
fstp dword ptr [ebp - 014h]
fldz
fstp dword ptr [ebp - 01Ch]
fldz
fstp dword ptr [ebp - 020h]
fldz
fstp dword ptr [ebp - 024h]
fldz
fstp dword ptr [ebp - 028h]
fldz
fstp dword ptr [ebp - 030h]
fldz
fstp dword ptr [ebp - 034h]
fldz
fstp dword ptr [ebp - 038h]
fldz
fstp dword ptr [ebp - 03Ch]
fld1
fstp dword ptr [ebp - 4]
fld1
fstp dword ptr [ebp - 018h]
fld1
fstp dword ptr [ebp - 02Ch]
fld1
fstp dword ptr [ebp - 040h]
jmp near ptr loc_7c1b20
loc_7c1a5f:
femms
push ebx
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
jmp near ptr loc_7c1b20
loc_7c1a73:
femms
push edi
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
jmp near ptr loc_7c1b20
loc_7c1a87:
femms
push ebx
push edi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
lea eax, [ebp - 040h]
push eax
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
jmp short loc_7c1b20
loc_7c1aa6:
femms
push ecx
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
jmp short loc_7c1b20
loc_7c1ab7:
femms
push ebx
push ecx
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
lea eax, [ebp - 040h]
push eax
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
jmp short loc_7c1b20
loc_7c1ad6:
femms
push edi
push ecx
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
lea eax, [ebp - 040h]
push eax
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
jmp short loc_7c1b20
loc_7c1af5:
femms
push edi
push ecx
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
push ebx
lea eax, [ebp - 040h]
push eax
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
lea eax, [ebp - 040h]
push eax
push esi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c0b37
femms
loc_7c1b20:
cmp dword ptr [ebp + 010h], esi
pop edi
pop esi
pop ebx
je near ptr loc_7c1bb9
femms
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 8]
movq mm1, qword ptr [eax]
movq mm2, qword ptr [eax + 8]
movq mm0, qword ptr [ecx]
pi2fd mm1, mm1
movq mm4, qword ptr [eax + 010h]
pi2fd mm2, mm2
movq mm3, mm2
punpckhdq mm3, mm3
pfrcp mm5, mm2
pfrcp mm3, mm3
pfsub mm0, mm1
punpckldq mm5, mm3
pfrcpit1 mm2, mm5
movd mm3, dword ptr [ecx + 8]
pfrcpit2 mm2, mm5
pfmul mm2, qword ptr ds:[unk_881cd8]
movq mm5, mm4
pfmul mm0, mm2
punpckhdq mm5, mm5
pfsub mm0, qword ptr ds:[unk_881cc8]
pfsub mm5, mm4
pfrcp mm6, mm5
pxor mm0, qword ptr ds:[unk_881cc0]
pfrcpit1 mm5, mm6
pfrcpit2 mm5, mm6
pfsub mm3, mm4
pfmul mm3, mm5
movq qword ptr [edx], mm0
movd dword ptr [edx + 8], mm3
femms
lea eax, [ebp - 040h]
push eax
push dword ptr [ebp + 8]
jmp short loc_7c1bc0
loc_7c1bb9:
lea eax, [ebp - 040h]
push eax
push dword ptr [ebp + 0Ch]
loc_7c1bc0:
push dword ptr [ebp + 8]
call near ptr sub_7c15ea
mov eax, dword ptr [ebp + 8]
leave
ret 018h
loc_7c1bcf:
dd offset loc_7c1a0a
dd offset loc_7c1a5f
dd offset loc_7c1a73
dd offset loc_7c1a87
dd offset loc_7c1aa6
dd offset loc_7c1ab7
dd offset loc_7c1ad6
dd offset loc_7c1af5
.text ends
end
