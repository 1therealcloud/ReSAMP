.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7bd372
.text segment byte public use32 'CODE'
sub_7bd372:
mov edx, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
movq mm1, qword ptr [edx + 010h]
movq mm3, qword ptr [edx + 028h]
movq mm4, qword ptr [edx + 038h]
movq mm2, mm0
mov eax, dword ptr [esp + 4]
punpckldq mm0, mm1
punpckhdq mm2, mm1
movq mm5, mm3
movq qword ptr [eax], mm0
movq qword ptr [eax + 010h], mm2
movq mm6, qword ptr [edx + 8]
punpckldq mm3, mm4
movq mm7, qword ptr [edx + 018h]
movq mm0, qword ptr [edx + 020h]
punpckhdq mm5, mm4
movq mm1, mm6
movq qword ptr [eax + 028h], mm3
movq qword ptr [eax + 038h], mm5
punpckldq mm6, mm7
movq mm4, qword ptr [edx + 030h]
movq mm2, mm0
punpckhdq mm1, mm7
movq qword ptr [eax + 020h], mm6
punpckhdq mm0, mm4
punpckldq mm2, mm4
movq qword ptr [eax + 030h], mm1
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 8], mm2
femms
ret 8
.text ends
end
