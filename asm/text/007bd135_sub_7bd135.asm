.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c290b:near
extern unk_881d00:byte
extern unk_881d08:byte
extern unk_881d18:byte
extern unk_881d20:byte
public sub_7bd135
.text segment byte public use32 'CODE'
sub_7bd135:
femms
sub esp, 014h
mov dword ptr [esp + 010h], ebp
mov ebp, esp
and esp, 0FFFFFFF8h
mov ecx, esp
push dword ptr [ebp + 01Ch]
push ecx
call near ptr sub_7c290b
mov eax, dword ptr [ebp + 018h]
movq mm0, qword ptr [esp]
movq mm1, qword ptr [esp + 8]
movq mm2, mm0
movq mm3, mm1
pfmul mm0, qword ptr ds:[unk_881d18]
pfmul mm1, qword ptr ds:[unk_881d20]
movq mm4, mm2
movq mm6, mm2
punpckldq mm4, mm4
punpckhdq mm6, mm6
movq mm5, mm4
movq mm7, mm6
psrlq mm5, 020h
psrlq mm7, 020h
pfmul mm4, mm0
pfmul mm5, mm1
pfmul mm6, mm0
pfmul mm7, mm1
pfadd mm4, qword ptr ds:[unk_881d08]
pfadd mm6, qword ptr ds:[unk_881d00]
movq qword ptr [eax], mm4
movq qword ptr [eax + 8], mm5
movq qword ptr [eax + 010h], mm6
movq qword ptr [eax + 018h], mm7
movq mm4, mm3
movq mm6, mm3
punpckldq mm4, mm4
punpckhdq mm6, mm6
movq mm5, mm4
movq mm7, mm6
psrlq mm5, 020h
psrlq mm7, 020h
pfmul mm4, mm0
pfmul mm5, mm1
pfmul mm6, mm0
pfmul mm7, mm1
pfadd mm5, qword ptr ds:[unk_881d08]
pfadd mm7, qword ptr ds:[unk_881d00]
movq qword ptr [eax + 020h], mm4
movq qword ptr [eax + 028h], mm5
movq qword ptr [eax + 030h], mm6
movq qword ptr [eax + 038h], mm7
mov esp, ebp
mov ebp, dword ptr [esp + 010h]
add esp, 014h
femms
ret 8
.text ends
end
