.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c15ea:near
extern sub_7c1675:near
extern unk_881cc0:byte
extern unk_881cc8:byte
extern unk_881cd0:byte
public sub_7c1841
public loc_7c1883
public loc_7c18d5
public loc_7c18d9
public loc_7c18dd
public loc_7c18ee
public loc_7c18f2
public loc_7c1903
public loc_7c1914
public loc_7c1931
public loc_7c19a2
public loc_7c19a9
.text segment byte public use32 'CODE'
sub_7c1841:
push ebp
mov ebp, esp
sub esp, 040h
mov ecx, dword ptr [ebp + 01Ch]
xor eax, eax
test ecx, ecx
setne al
push ebx
mov ebx, dword ptr [ebp + 014h]
xor edx, edx
push esi
push edi
mov edi, dword ptr [ebp + 018h]
shl eax, 1
test edi, edi
setne dl
lea esi, [ebp - 040h]
or eax, edx
xor edx, edx
shl eax, 1
test ebx, ebx
setne dl
or eax, edx
cmp eax, 7
db 0Fh,087h,0B5h,00h,00h,00h ; ja 0x7c1931
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7c19a9]
dd offset loc_7c19a9
loc_7c1883:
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
jmp short loc_7c1931
loc_7c18d5:
mov esi, ebx
jmp short loc_7c1931
loc_7c18d9:
mov esi, edi
jmp short loc_7c1931
loc_7c18dd:
femms
push ebx
push edi
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
femms
jmp short loc_7c1931
loc_7c18ee:
mov esi, ecx
jmp short loc_7c1931
loc_7c18f2:
femms
push ebx
push ecx
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
femms
jmp short loc_7c1931
loc_7c1903:
femms
push edi
push ecx
lea eax, [ebp - 040h]
push eax
call near ptr sub_7c1675
femms
jmp short loc_7c1931
loc_7c1914:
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
femms
loc_7c1931:
push esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_7c15ea
cmp dword ptr [ebp + 010h], 0
pop edi
pop esi
pop ebx
je short loc_7c19a2
femms
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 010h]
movq mm0, qword ptr [eax]
movd mm1, dword ptr [eax + 8]
movq mm2, qword ptr [ecx]
pxor mm0, qword ptr ds:[unk_881cc0]
movq mm3, qword ptr [ecx + 8]
movq mm4, qword ptr [ecx + 010h]
pi2fd mm2, mm2
pi2fd mm3, mm3
pfadd mm0, qword ptr ds:[unk_881cc8]
pfmul mm3, qword ptr ds:[unk_881cd0]
movq mm5, mm4
punpckhdq mm5, mm5
pfsub mm5, mm4
pfmul mm0, mm3
pfmul mm1, mm5
pfadd mm1, mm4
pfadd mm0, mm2
movq qword ptr [eax], mm0
movd dword ptr [eax + 8], mm1
femms
loc_7c19a2:
mov eax, dword ptr [ebp + 8]
leave
ret 018h
loc_7c19a9:
dd offset loc_7c1883
dd offset loc_7c18d5
dd offset loc_7c18d9
dd offset loc_7c18dd
dd offset loc_7c18ee
dd offset loc_7c18f2
dd offset loc_7c1903
dd offset loc_7c1914
.text ends
end
