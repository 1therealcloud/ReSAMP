.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c22fc
.text segment byte public use32 'CODE'
sub_7c22fc:
femms
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [ecx]
movq mm1, mm0
punpckldq mm0, mm0
punpckhdq mm1, mm1
movq mm2, qword ptr [ecx + 8]
movq mm3, mm2
punpckldq mm2, mm2
punpckhdq mm3, mm3
movq mm4, mm0
pfmul mm0, qword ptr [edx]
movq mm5, mm1
pfmul mm1, qword ptr [edx + 010h]
movq mm6, mm2
pfmul mm2, qword ptr [edx + 020h]
movq mm7, mm3
pfmul mm3, qword ptr [edx + 030h]
pfadd mm0, mm1
pfmul mm4, qword ptr [edx + 8]
pfadd mm2, mm3
pfmul mm5, qword ptr [edx + 018h]
pfmul mm6, qword ptr [edx + 028h]
pfmul mm7, qword ptr [edx + 038h]
pfadd mm0, mm2
pfadd mm4, mm5
pfadd mm6, mm7
pfadd mm4, mm6
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm4
femms
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
