.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881d00:byte
extern unk_881d08:byte
public sub_7bcffa
.text segment byte public use32 'CODE'
sub_7bcffa:
mov eax, dword ptr [esp + 4]
femms
movd mm4, dword ptr [esp + 010h]
movq mm1, qword ptr ds:[unk_881d00]
pxor mm0, mm0
movq mm2, qword ptr ds:[unk_881d08]
movd mm3, dword ptr [esp + 8]
movd mm5, dword ptr [esp + 0Ch]
punpckldq mm4, mm2
punpckldq mm3, mm5
movq qword ptr [eax], mm2
movq qword ptr [eax + 8], mm0
movq qword ptr [eax + 010h], mm1
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 028h], mm2
movq qword ptr [eax + 030h], mm3
movq qword ptr [eax + 038h], mm4
femms
ret 010h
.text ends
end
