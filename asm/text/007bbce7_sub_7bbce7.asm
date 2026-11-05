.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c4120:near
extern unk_881cc0:byte
extern unk_881cd0:byte
public sub_7bbce7
.text segment byte public use32 'CODE'
sub_7bbce7:
femms
movq mm0, qword ptr ds:[unk_881cd0]
push ebx
push esi
sub esp, 018h
movq mm1, mm0
pfmul mm0, qword ptr [esp + 030h]
pfmul mm1, qword ptr [esp + 028h]
movq qword ptr [esp + 010h], mm1
call near ptr sub_7c4120
movq qword ptr [esp], mm0
movq mm0, qword ptr [esp + 010h]
punpckhdq mm0, mm0
call near ptr sub_7c4120
movq qword ptr [esp + 8], mm0
movq mm0, qword ptr [esp + 010h]
call near ptr sub_7c4120
movq mm1, qword ptr [esp]
movq mm2, qword ptr [esp + 8]
mov eax, dword ptr [esp + 024h]
movq mm7, qword ptr ds:[unk_881cc0]
movq mm3, mm0
movq mm4, mm0
movq mm5, mm0
punpckldq mm0, mm0
punpckldq mm3, mm3
punpckhdq mm4, mm4
punpckhdq mm5, mm5
pxor mm0, mm7
psrlq mm7, 020h
movq mm6, mm2
punpckldq mm2, mm2
punpckhdq mm6, mm6
pxor mm5, mm7
pfmul mm0, mm6
pfmul mm3, mm2
pfmul mm4, mm2
pfmul mm5, mm6
movq mm7, mm1
punpckhdq mm7, mm7
punpckldq mm7, mm1
pfmul mm0, mm1
pfmul mm3, mm7
pfmul mm4, mm7
pfmul mm5, mm1
pfadd mm0, mm4
pfadd mm3, mm5
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm3
femms
add esp, 018h
pop esi
pop ebx
ret 010h
.text ends
end
