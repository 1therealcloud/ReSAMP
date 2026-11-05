.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c0fbe
.text segment byte public use32 'CODE'
sub_7c0fbe:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
movq mm4, qword ptr [eax]
movd mm6, dword ptr [esp + 014h]
movd mm1, dword ptr [edx + 8]
movq mm2, qword ptr [ecx]
movd mm3, dword ptr [ecx + 8]
movd mm5, dword ptr [eax + 8]
pfsub mm0, mm4
movd mm7, dword ptr [esp + 018h]
pfsub mm1, mm5
mov eax, dword ptr [esp + 4]
pfsub mm2, mm4
punpckldq mm6, mm6
pfsub mm3, mm5
pfmul mm0, mm6
punpckldq mm7, mm7
pfmul mm1, mm6
pfadd mm0, mm4
pfmul mm2, mm7
pfadd mm1, mm5
pfmul mm3, mm7
pfadd mm0, mm2
pfadd mm1, mm3
movq qword ptr [eax], mm0
movd dword ptr [eax + 8], mm1
femms
ret 018h
.text ends
end
