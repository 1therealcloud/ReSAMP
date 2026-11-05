.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cb8:byte
public sub_7c2726
.text segment byte public use32 'CODE'
sub_7c2726:
femms
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
movd mm1, dword ptr [edx + 8]
movq mm2, qword ptr [ecx]
movd mm3, dword ptr [ecx + 8]
pfmul mm2, mm0
pfmul mm3, mm1
pfacc mm2, mm2
pfadd mm2, mm3
movq qword ptr [eax], mm0
pxor mm2, qword ptr ds:[unk_881cb8]
movd dword ptr [eax + 8], mm1
movd dword ptr [eax + 0Ch], mm2
femms
ret 0Ch
.text ends
end
