.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c20:byte
extern unk_881c40:byte
public sub_7be8de
public loc_7bec11
public loc_7bede3
public loc_7bee0a
.text segment byte public use32 'CODE'
sub_7be8de:
mov eax, dword ptr [esp + 4]
movd mm6, dword ptr [esp + 8]
pxor mm7, mm7
mov edx, dword ptr [esp + 010h]
movq mm5, qword ptr ds:[unk_881c20]
mov ecx, dword ptr [esp + 0Ch]
movq qword ptr [eax], mm6
movq qword ptr [eax + 8], mm7
movd dword ptr [eax + 010h], mm7
sub esp, 040h
movd dword ptr [eax + 014h], mm6
movq qword ptr [eax + 018h], mm7
test edx, edx
movq qword ptr [eax + 020h], mm7
movq qword ptr [eax + 028h], mm6
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm5
je near ptr loc_7bede3
movq mm0, qword ptr [edx]
movq mm1, qword ptr [edx + 8]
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
movq qword ptr [esp + 030h], mm0
pfadd mm7, mm3
pfacc mm3, mm3
movq mm4, mm1
punpckhdq mm6, mm5
pfsubr mm3, qword ptr ds:[unk_881c40]
pfsubr mm7, qword ptr ds:[unk_881c40]
punpckldq mm3, mm0
pfadd mm1, mm6
movq qword ptr [esp + 028h], mm3
pfsub mm4, mm6
movq mm3, mm2
pfadd mm2, mm5
pfsub mm3, mm5
movq mm5, mm4
punpckldq mm2, mm0
movq mm6, mm1
punpckldq mm4, mm7
punpckldq mm1, mm1
movq qword ptr [esp + 018h], mm2
punpckhdq mm5, mm0
db 0Fh,062h,05h ; punpckldq mm0, dword ptr [0x881c40]
dd offset unk_881c40
movq qword ptr [esp + 8], mm5
punpckhdq mm6, mm6
movq qword ptr [esp + 010h], mm4
punpckhdq mm7, mm1
punpckldq mm6, mm3
movq qword ptr [esp], mm7
movq qword ptr [esp + 020h], mm6
movq qword ptr [esp + 038h], mm0
test ecx, ecx
je near ptr loc_7bec11
movq mm0, qword ptr [eax + 030h]
movd mm1, dword ptr [eax + 038h]
movq mm2, qword ptr [ecx]
movd mm3, dword ptr [ecx + 8]
pfsub mm0, mm2
pfsub mm1, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm1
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
movq mm0, qword ptr [eax + 030h]
movd mm1, dword ptr [eax + 038h]
movq mm2, qword ptr [ecx]
movd mm3, dword ptr [ecx + 8]
pfadd mm0, mm2
pfadd mm1, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm1
jmp near ptr loc_7bede3
loc_7bec11:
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
loc_7bede3:
mov edx, dword ptr [esp + 054h]
test edx, edx
je short loc_7bee0a
movq mm0, qword ptr [edx]
movd mm1, dword ptr [edx + 8]
movq mm2, qword ptr [eax + 030h]
movd mm3, dword ptr [eax + 038h]
pfadd mm0, mm2
pfadd mm1, mm3
movq qword ptr [eax + 030h], mm0
movd dword ptr [eax + 038h], mm1
loc_7bee0a:
add esp, 040h
femms
ret 014h
.text ends
end
