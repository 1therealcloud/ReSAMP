.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c21c5
.text segment byte public use32 'CODE'
sub_7c21c5:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
movd mm6, dword ptr [esp + 014h]
movq mm0, qword ptr [edx]
movq mm2, qword ptr [ecx]
movq mm4, qword ptr [eax]
punpckldq mm6, mm6
movd mm7, dword ptr [esp + 018h]
pfsub mm0, mm4
mov eax, dword ptr [esp + 4]
punpckldq mm7, mm7
pfmul mm0, mm6
pfsub mm2, mm4
pfadd mm4, mm0
pfmul mm2, mm7
pfadd mm4, mm2
movq qword ptr [eax], mm4
femms
ret 018h
.text ends
end
