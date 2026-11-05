.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cc8:byte
extern unk_881cd8:byte
extern unk_881ce0:byte
public sub_7c212d
.text segment byte public use32 'CODE'
sub_7c212d:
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
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
punpckldq mm1, mm1
mov edx, dword ptr [esp + 0Ch]
punpckldq mm6, mm6
punpckldq mm7, mm7
punpckldq mm2, mm2
pfmul mm2, qword ptr [ecx]
mov ecx, dword ptr [esp + 010h]
pfmul mm6, qword ptr [edx]
mov edx, dword ptr [esp + 014h]
pfadd mm2, mm6
pfmul mm1, qword ptr [ecx]
pfmul mm7, qword ptr [edx]
pfadd mm1, mm7
pfadd mm2, mm1
movq qword ptr [eax], mm2
femms
ret 018h
.text ends
end
