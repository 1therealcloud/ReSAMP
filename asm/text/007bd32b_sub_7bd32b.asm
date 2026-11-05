.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881d00:byte
public sub_7bd32b
.text segment byte public use32 'CODE'
sub_7bd32b:
femms
mov eax, dword ptr [esp + 4]
movd mm3, dword ptr [esp + 0Ch]
movq mm1, qword ptr ds:[unk_881d00]
movd mm2, dword ptr [esp + 8]
pxor mm0, mm0
psllq mm3, 020h
movd mm4, dword ptr [esp + 010h]
movq qword ptr [eax], mm2
movq qword ptr [eax + 8], mm0
movq qword ptr [eax + 018h], mm0
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 030h], mm0
movq qword ptr [eax + 010h], mm3
movq qword ptr [eax + 028h], mm4
movq qword ptr [eax + 038h], mm1
femms
ret 010h
.text ends
end
