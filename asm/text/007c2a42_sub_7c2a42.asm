.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881d00:byte
extern unk_881d30:byte
extern unk_881d38:byte
public sub_7c2a42
.text segment byte public use32 'CODE'
sub_7c2a42:
femms
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [ecx]
movq mm6, mm0
movq mm1, qword ptr [ecx + 8]
movq mm7, mm1
movd mm2, dword ptr [esp + 0Ch]
movq mm3, mm2
pfmul mm0, qword ptr ds:[unk_881d30]
pfmul mm1, qword ptr ds:[unk_881d38]
pfadd mm0, mm1
pfacc mm0, mm0
punpckldq mm2, mm2
por mm3, qword ptr ds:[unk_881d00]
movq mm1, mm0
psrlq mm1, 020h
pfsub mm6, mm0
pfsub mm7, mm1
pfmul mm6, mm2
pfmul mm7, mm3
pfadd mm6, mm0
pfadd mm7, mm1
movq qword ptr [eax], mm6
movq qword ptr [eax + 8], mm7
femms
ret 0Ch
.text ends
end
