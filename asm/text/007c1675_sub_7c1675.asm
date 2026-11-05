.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c1675
.text segment byte public use32 'CODE'
sub_7c1675:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 4]
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [ecx + 8]
movq mm4, qword ptr [edx]
punpckhdq mm2, mm0
movq mm5, qword ptr [edx + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [edx + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [edx + 8]
movq mm7, qword ptr [edx + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [edx + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [edx + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [edx + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [ecx + 010h]
pfadd mm3, mm2
movq mm1, qword ptr [ecx + 018h]
movq qword ptr [eax], mm7
movq mm4, qword ptr [edx]
movq qword ptr [eax + 8], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [edx + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [edx + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [edx + 8]
movq mm7, qword ptr [edx + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [edx + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [edx + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [edx + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [ecx + 020h]
pfadd mm3, mm2
movq mm1, qword ptr [ecx + 028h]
movq qword ptr [eax + 010h], mm7
movq mm4, qword ptr [edx]
movq qword ptr [eax + 018h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [edx + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [edx + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [edx + 8]
movq mm7, qword ptr [edx + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [edx + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [edx + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [edx + 038h]
pfadd mm7, mm6
movq mm0, qword ptr [ecx + 030h]
pfadd mm3, mm2
movq mm1, qword ptr [ecx + 038h]
movq qword ptr [eax + 020h], mm7
movq mm4, qword ptr [edx]
movq qword ptr [eax + 028h], mm3
punpckhdq mm2, mm0
movq mm5, qword ptr [edx + 010h]
punpckhdq mm3, mm1
movq mm6, qword ptr [edx + 020h]
punpckldq mm0, mm0
punpckldq mm1, mm1
pfmul mm4, mm0
punpckhdq mm2, mm2
pfmul mm0, qword ptr [edx + 8]
movq mm7, qword ptr [edx + 030h]
pfmul mm5, mm2
punpckhdq mm3, mm3
pfmul mm2, qword ptr [edx + 018h]
pfadd mm5, mm4
pfmul mm6, mm1
pfadd mm2, mm0
pfmul mm1, qword ptr [edx + 028h]
pfadd mm6, mm5
pfmul mm7, mm3
pfadd mm2, mm1
pfmul mm3, qword ptr [edx + 038h]
pfadd mm7, mm6
pfadd mm3, mm2
movq qword ptr [eax + 030h], mm7
movq qword ptr [eax + 038h], mm3
femms
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
