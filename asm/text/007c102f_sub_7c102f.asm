.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cc8:byte
extern unk_881cd8:byte
extern unk_881ce0:byte
public sub_7c102f
.text segment byte public use32 'CODE'
sub_7c102f:
femms
movd mm0, dword ptr [esp + 018h]
movq mm1, mm0
pfmul mm1, mm1
movq mm2, mm1
pfmul mm2, mm0
movq mm3, qword ptr ds:[unk_881cd8]
movq mm4, mm1
movq mm7, mm2
pfsub mm7, mm1
pfmul mm4, mm3
movq mm6, mm2
pfmul mm1, qword ptr ds:[unk_881ce0]
pfmul mm2, mm3
pfsub mm6, mm4
movq mm5, mm1
pfsub mm1, mm2
pfadd mm6, mm0
pfsub mm2, mm5
pfadd mm2, qword ptr ds:[unk_881cc8]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
punpckldq mm7, mm7
punpckldq mm1, mm1
punpckldq mm6, mm6
punpckldq mm2, mm2
movq mm5, mm7
pfmul mm7, qword ptr [eax]
movq mm0, mm1
pfmul mm1, qword ptr [ecx]
movd mm4, dword ptr [eax + 8]
pfmul mm5, mm4
movd mm3, dword ptr [ecx + 8]
pfmul mm0, mm3
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
movq mm4, mm6
pfmul mm6, qword ptr [edx]
movq mm3, mm2
pfadd mm1, mm7
pfadd mm0, mm5
pfmul mm2, qword ptr [ecx]
movd mm7, dword ptr [edx + 8]
pfmul mm4, mm7
movd mm5, dword ptr [ecx + 8]
pfmul mm3, mm5
pfadd mm2, mm6
pfadd mm3, mm4
pfadd mm1, mm2
pfadd mm0, mm3
movq qword ptr [eax], mm1
movd dword ptr [eax + 8], mm0
femms
ret 018h
.text ends
end
