.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cb0:byte
public sub_7c220e
.text segment byte public use32 'CODE'
sub_7c220e:
mov edx, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
movq mm1, mm0
pfmul mm0, mm0
mov eax, dword ptr [esp + 4]
pfacc mm0, mm0
movq mm2, mm0
pfrsqrt mm4, mm0
pfcmpgt mm2, qword ptr ds:[unk_881cb0]
movq mm5, mm4
pfmul mm4, mm4
pfrsqit1 mm4, mm0
pand mm1, mm2
pfrcpit2 mm4, mm5
pfmul mm1, mm4
movq qword ptr [eax], mm1
femms
ret 8
.text ends
end
