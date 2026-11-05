.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c58:byte
public sub_7bb77c
.text segment byte public use32 'CODE'
sub_7bb77c:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
movq mm2, qword ptr [edx]
movq mm3, qword ptr [edx + 8]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [eax]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [eax + 8]
punpckldq mm4, mm2
punpckldq mm5, mm3
mov eax, dword ptr [esp + 4]
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [edx]
pfsub mm4, mm5
movq mm5, qword ptr [edx + 8]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [eax], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [eax + 8], mm6
femms
ret 0Ch
.text ends
end
