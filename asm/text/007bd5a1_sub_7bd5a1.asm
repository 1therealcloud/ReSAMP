.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c20:byte
extern unk_881c30:byte
extern unk_881c40:byte
public sub_7bd5a1
public loc_7bddb0
public loc_7be1c8
public loc_7be206
public loc_7be238
public loc_7be535
public loc_7be70b
public loc_7be731
.text segment byte public use32 'CODE'
sub_7bd5a1:
push ebp
mov ebp, esp
sub esp, 0C0h
mov edx, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 010h]
and esp, 0FFFFFFF8h
test edx, edx
mov eax, dword ptr [ebp + 8]
je near ptr loc_7be206
test ecx, ecx
je near ptr loc_7be1c8
movq mm1, qword ptr ds:[unk_881c20]
movq mm2, qword ptr [edx]
movd mm4, dword ptr [edx + 8]
pxor mm5, mm5
movq mm3, mm2
punpckldq mm2, mm5
movq mm0, mm5
punpckhdq mm5, mm3
movq qword ptr [esp], mm2
movq qword ptr [esp + 8], mm0
movq qword ptr [esp + 010h], mm5
movq qword ptr [esp + 018h], mm0
movq qword ptr [esp + 020h], mm0
movq qword ptr [esp + 028h], mm4
movq qword ptr [esp + 030h], mm0
movq qword ptr [esp + 038h], mm1
lea eax, [esp + 040h]
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [ecx + 8]
movq mm2, mm0
movq mm3, mm0
pfadd mm0, mm0
movq mm4, mm1
movq mm7, mm1
pfadd mm1, mm1
punpckhdq mm2, mm2
movq mm5, mm0
punpckhdq mm4, mm4
pfmul mm3, mm0
punpckldq mm1, mm0
punpckldq mm7, mm7
pfmul mm5, mm4
movq mm6, mm1
pfmul mm7, mm1
pfmul mm1, mm2
pxor mm0, mm0
pfmul mm6, mm4
movq mm2, mm1
punpckhdq mm1, mm7
punpckldq mm7, mm7
punpckldq mm6, mm6
movq qword ptr [eax + 030h], mm0
pfadd mm7, mm3
pfacc mm3, mm3
movq mm4, mm1
punpckhdq mm6, mm5
pfsubr mm3, qword ptr ds:[unk_881c40]
pfsubr mm7, qword ptr ds:[unk_881c40]
punpckldq mm3, mm0
pfadd mm1, mm6
movq qword ptr [eax + 028h], mm3
pfsub mm4, mm6
movq mm3, mm2
pfadd mm2, mm5
pfsub mm3, mm5
movq mm5, mm4
punpckldq mm2, mm0
movq mm6, mm1
punpckldq mm4, mm7
punpckldq mm1, mm1
movq qword ptr [eax + 018h], mm2
punpckhdq mm5, mm0
db 0Fh,062h,05h ; punpckldq mm0, dword ptr [0x881c40]
dd offset unk_881c40
movq qword ptr [eax + 8], mm5
punpckhdq mm6, mm6
movq qword ptr [eax + 010h], mm4
punpckhdq mm7, mm1
punpckldq mm6, mm3
movq qword ptr [eax], mm7
movq qword ptr [eax + 020h], mm6
movq qword ptr [eax + 038h], mm0
mov edx, dword ptr [ebp + 0Ch]
test edx, edx
je near ptr loc_7bddb0
movq mm0, qword ptr [esp + 040h]
movq mm1, qword ptr [esp + 050h]
movq mm3, qword ptr [esp + 068h]
movq mm4, qword ptr [esp + 078h]
movq mm2, mm0
punpckldq mm0, mm1
punpckhdq mm2, mm1
movq mm5, mm3
movq qword ptr [esp + 080h], mm0
movq qword ptr [esp + 090h], mm2
movq mm6, qword ptr [esp + 048h]
punpckldq mm3, mm4
movq mm7, qword ptr [esp + 058h]
movq mm0, qword ptr [esp + 060h]
punpckhdq mm5, mm4
movq mm1, mm6
movq qword ptr [esp + 0A8h], mm3
movq qword ptr [esp + 0B8h], mm5
punpckldq mm6, mm7
movq mm4, qword ptr [esp + 070h]
movq mm2, mm0
punpckhdq mm1, mm7
movq qword ptr [esp + 0A0h], mm6
punpckhdq mm0, mm4
punpckldq mm2, mm4
movq qword ptr [esp + 0B0h], mm1
movq qword ptr [esp + 098h], mm0
movq qword ptr [esp + 088h], mm2
mov eax, dword ptr [ebp + 8]
movq mm3, qword ptr [edx]
movd mm4, dword ptr [edx + 8]
movd mm1, dword ptr ds:[unk_881c30]
pxor mm0, mm0
movq mm2, mm1
punpckhdq mm2, mm2
punpckldq mm2, mm1
movq qword ptr [eax], mm1
movq qword ptr [eax + 8], mm0
movq qword ptr [eax + 010h], mm2
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 028h], mm1
pfsub mm2, mm4
pfsub mm0, mm3
movq qword ptr [eax + 038h], mm2
movq qword ptr [eax + 030h], mm0
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp + 080h]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 090h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 0A0h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 088h]
movq mm7, qword ptr [esp + 0B0h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 098h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 0A8h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 0B8h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp + 080h]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 090h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 0A0h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 088h]
movq mm7, qword ptr [esp + 0B0h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 098h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 0A8h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 0B8h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp + 080h]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 090h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 0A0h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 088h]
movq mm7, qword ptr [esp + 0B0h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 098h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 0A8h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 0B8h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp + 080h]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 090h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 0A0h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 088h]
movq mm7, qword ptr [esp + 0B0h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 098h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 0A8h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 0B8h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp + 040h]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
movq mm0, qword ptr [edx]
movq mm1, qword ptr [eax + 030h]
movd mm2, dword ptr [edx + 8]
movd mm3, dword ptr [eax + 038h]
pfadd mm0, mm1
pfadd mm2, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm2
jmp near ptr loc_7be238
loc_7bddb0:
mov eax, dword ptr [ebp + 8]
movq mm0, qword ptr [esp + 040h]
movq mm1, qword ptr [esp + 050h]
movq mm3, qword ptr [esp + 068h]
movq mm4, qword ptr [esp + 078h]
movq mm2, mm0
punpckldq mm0, mm1
punpckhdq mm2, mm1
movq mm5, mm3
movq qword ptr [eax], mm0
movq qword ptr [eax + 010h], mm2
movq mm6, qword ptr [esp + 048h]
punpckldq mm3, mm4
movq mm7, qword ptr [esp + 058h]
movq mm0, qword ptr [esp + 060h]
punpckhdq mm5, mm4
movq mm1, mm6
movq qword ptr [eax + 028h], mm3
movq qword ptr [eax + 038h], mm5
punpckldq mm6, mm7
movq mm4, qword ptr [esp + 070h]
movq mm2, mm0
punpckhdq mm1, mm7
movq qword ptr [eax + 020h], mm6
punpckhdq mm0, mm4
punpckldq mm2, mm4
movq qword ptr [eax + 030h], mm1
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 8], mm2
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 8]
movq mm7, qword ptr [esp + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 038h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp + 040h]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
jmp short loc_7be238
loc_7be1c8:
movq mm1, qword ptr ds:[unk_881c20]
movq mm2, qword ptr [edx]
movd mm4, dword ptr [edx + 8]
pxor mm5, mm5
movq mm3, mm2
punpckldq mm2, mm5
movq mm0, mm5
punpckhdq mm5, mm3
movq qword ptr [eax], mm2
movq qword ptr [eax + 8], mm0
movq qword ptr [eax + 010h], mm5
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 028h], mm4
movq qword ptr [eax + 030h], mm0
movq qword ptr [eax + 038h], mm1
jmp short loc_7be238
loc_7be206:
movd mm1, dword ptr ds:[unk_881c30]
pxor mm0, mm0
movq mm2, mm1
punpckhdq mm2, mm2
punpckldq mm2, mm1
movq qword ptr [eax], mm1
movq qword ptr [eax + 8], mm0
movq qword ptr [eax + 010h], mm2
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 028h], mm1
movq qword ptr [eax + 030h], mm0
movq qword ptr [eax + 038h], mm2
loc_7be238:
mov ecx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 018h]
test ecx, ecx
je near ptr loc_7be70b
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [ecx + 8]
movq mm2, mm0
movq mm3, mm0
pfadd mm0, mm0
movq mm4, mm1
movq mm7, mm1
pfadd mm1, mm1
punpckhdq mm2, mm2
movq mm5, mm0
punpckhdq mm4, mm4
pfmul mm3, mm0
punpckldq mm1, mm0
punpckldq mm7, mm7
pfmul mm5, mm4
movq mm6, mm1
pfmul mm7, mm1
pfmul mm1, mm2
pxor mm0, mm0
pfmul mm6, mm4
movq mm2, mm1
punpckhdq mm1, mm7
punpckldq mm7, mm7
punpckldq mm6, mm6
movq qword ptr [esp + 070h], mm0
pfadd mm7, mm3
pfacc mm3, mm3
movq mm4, mm1
punpckhdq mm6, mm5
pfsubr mm3, qword ptr ds:[unk_881c40]
pfsubr mm7, qword ptr ds:[unk_881c40]
punpckldq mm3, mm0
pfadd mm1, mm6
movq qword ptr [esp + 068h], mm3
pfsub mm4, mm6
movq mm3, mm2
pfadd mm2, mm5
pfsub mm3, mm5
movq mm5, mm4
punpckldq mm2, mm0
movq mm6, mm1
punpckldq mm4, mm7
punpckldq mm1, mm1
movq qword ptr [esp + 058h], mm2
punpckhdq mm5, mm0
db 0Fh,062h,05h ; punpckldq mm0, dword ptr [0x881c40]
dd offset unk_881c40
movq qword ptr [esp + 048h], mm5
punpckhdq mm6, mm6
movq qword ptr [esp + 050h], mm4
punpckhdq mm7, mm1
punpckldq mm6, mm3
movq qword ptr [esp + 040h], mm7
movq qword ptr [esp + 060h], mm6
movq qword ptr [esp + 078h], mm0
test edx, edx
je near ptr loc_7be535
movq mm0, qword ptr [eax + 030h]
movd mm1, dword ptr [eax + 038h]
movq mm2, qword ptr [edx]
movd mm3, dword ptr [edx + 8]
pfsub mm0, mm2
pfsub mm1, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm1
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp + 040h]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
movq mm0, qword ptr [eax + 030h]
movd mm1, dword ptr [eax + 038h]
movq mm2, qword ptr [edx]
movd mm3, dword ptr [edx + 8]
pfadd mm0, mm2
pfadd mm1, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm1
jmp near ptr loc_7be70b
loc_7be535:
movq mm0, qword ptr [eax]
movq mm1, qword ptr [eax + 8]
movq mm4, qword ptr [esp + 040h]
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
movq mm0, qword ptr [eax + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [eax + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [esp + 040h]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [esp + 050h]
punpckhdq mm3, mm1
movq mm6, qword ptr [esp + 060h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [esp + 048h]
movq mm7, qword ptr [esp + 070h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [esp + 058h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [esp + 068h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [esp + 078h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
loc_7be70b:
mov ecx, dword ptr [ebp + 020h]
test ecx, ecx
je short loc_7be731
movq mm0, qword ptr [eax + 030h]
movd mm1, dword ptr [eax + 038h]
movq mm2, qword ptr [ecx]
movd mm3, dword ptr [ecx + 8]
pfadd mm0, mm2
pfadd mm1, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm1
loc_7be731:
mov esp, ebp
pop ebp
femms
ret 01Ch
.text ends
end
