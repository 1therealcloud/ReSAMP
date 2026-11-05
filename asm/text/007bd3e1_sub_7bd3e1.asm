.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c30:byte
public sub_7bd3e1
.text segment byte public use32 'CODE'
sub_7bd3e1:
movd mm1, dword ptr ds:[unk_881c30]
mov eax, dword ptr [esp + 4]
pxor mm0, mm0
movq mm2, mm1
movq qword ptr [eax], mm1
movq qword ptr [eax + 8], mm0
movq qword ptr [eax + 018h], mm0
punpckhdq mm2, mm2
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 028h], mm1
punpckldq mm2, mm1
movq qword ptr [eax + 030h], mm0
movq qword ptr [eax + 010h], mm2
movq qword ptr [eax + 038h], mm2
femms
ret
.text ends
end
