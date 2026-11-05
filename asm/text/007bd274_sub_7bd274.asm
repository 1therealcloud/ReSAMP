.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c4120:near
extern unk_881c90:byte
extern unk_881cb8:byte
extern unk_881d00:byte
extern unk_881d08:byte
public sub_7bd274
.text segment byte public use32 'CODE'
sub_7bd274:
push ebx
push esi
femms
movd mm0, dword ptr [esp + 010h]
call near ptr sub_7c4120
mov eax, dword ptr [esp + 0Ch]
movq mm4, mm0
pand mm0, qword ptr ds:[unk_881c90]
pxor mm1, mm1
movq mm2, qword ptr ds:[unk_881d08]
movq mm3, qword ptr ds:[unk_881d00]
psrlq mm4, 020h
movq qword ptr [eax + 010h], mm3
movq qword ptr [eax + 018h], mm1
movq qword ptr [eax + 030h], mm1
movq qword ptr [eax + 038h], mm3
movq qword ptr [eax + 020h], mm4
pxor mm4, qword ptr ds:[unk_881cb8]
movq qword ptr [eax], mm0
movq qword ptr [eax + 028h], mm0
movq qword ptr [eax + 8], mm4
femms
pop esi
pop ebx
ret 8
.text ends
end
