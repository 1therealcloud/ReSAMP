.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cd0:byte
extern unk_881d00:byte
public sub_7c29ed
.text segment byte public use32 'CODE'
sub_7c29ed:
femms
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [ecx + 8]
movq mm2, qword ptr ds:[unk_881cd0]
movd mm3, dword ptr [esp + 0Ch]
movq mm5, mm3
punpckldq mm3, mm3
movq mm4, mm2
pfsub mm0, mm2
psrlq mm4, 020h
por mm5, qword ptr ds:[unk_881d00]
pfsub mm1, mm4
pfmul mm0, mm3
pfmul mm1, mm5
pfadd mm0, mm2
pfadd mm1, mm4
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm1
femms
ret 0Ch
.text ends
end
