.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c250f
.text segment byte public use32 'CODE'
sub_7c250f:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
movq mm1, qword ptr [edx + 8]
movq mm2, qword ptr [ecx]
movq mm3, qword ptr [ecx + 8]
movq mm4, qword ptr [eax]
movq mm5, qword ptr [eax + 8]
movd mm6, dword ptr [esp + 014h]
movd mm7, dword ptr [esp + 018h]
pfsub mm0, mm4
pfsub mm1, mm5
mov eax, dword ptr [esp + 4]
pfsub mm2, mm4
pfsub mm3, mm5
punpckldq mm6, mm6
punpckldq mm7, mm7
pfmul mm0, mm6
pfmul mm1, mm6
pfmul mm2, mm7
pfadd mm0, mm4
pfmul mm3, mm7
pfadd mm1, mm5
pfadd mm0, mm2
pfadd mm1, mm3
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm1
femms
ret 018h
.text ends
end
