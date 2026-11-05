.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c90:byte
extern unk_881cb0:byte
public sub_7c290b
.text segment byte public use32 'CODE'
sub_7c290b:
mov edx, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
movq mm2, qword ptr [edx + 8]
movq mm1, mm0
movq mm3, mm2
pand mm2, qword ptr ds:[unk_881c90]
pfmul mm0, mm0
pfmul mm2, mm2
pfadd mm0, mm2
pfacc mm0, mm0
movq mm5, mm0
pfrsqrt mm4, mm0
pfcmpgt mm5, qword ptr ds:[unk_881cb0]
movq mm2, mm4
pfmul mm2, mm4
pfrsqit1 mm0, mm2
mov eax, dword ptr [esp + 4]
pand mm1, mm5
pand mm3, mm5
pfrcpit2 mm0, mm4
pfmul mm1, mm0
pfmul mm3, mm0
movq qword ptr [eax], mm1
movq qword ptr [eax + 8], mm3
femms
ret 8
.text ends
end
