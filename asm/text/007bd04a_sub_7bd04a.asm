.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c290b:near
extern unk_881d10:byte
public sub_7bd04a
.text segment byte public use32 'CODE'
sub_7bd04a:
femms
sub esp, 014h
mov dword ptr [esp + 010h], ebp
mov ebp, esp
and esp, 0FFFFFFF8h
mov ecx, esp
push dword ptr [ebp + 020h]
push ecx
call near ptr sub_7c290b
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 01Ch]
movq mm0, qword ptr [esp]
movq mm1, qword ptr [ecx]
movq mm6, mm1
pfmul mm1, mm0
movq mm2, qword ptr [esp + 8]
movq mm3, qword ptr [ecx + 8]
movq mm7, mm3
pfmul mm3, mm2
pfadd mm1, mm3
pxor mm0, qword ptr ds:[unk_881d10]
pxor mm2, qword ptr ds:[unk_881d10]
pfacc mm1, mm1
movq mm4, mm0
movq mm5, mm0
punpckldq mm3, mm1
psllq mm1, 020h
psrlq mm3, 020h
punpckldq mm4, mm4
punpckldq mm5, mm5
pfmul mm4, mm6
pfmul mm5, mm7
pfadd mm4, mm3
movq qword ptr [eax], mm4
movq qword ptr [eax + 8], mm5
movq mm4, mm0
movq mm5, mm0
punpckhdq mm4, mm4
punpckhdq mm5, mm5
pfmul mm4, mm6
pfmul mm5, mm7
pfadd mm4, mm1
movq qword ptr [eax + 010h], mm4
movq qword ptr [eax + 018h], mm5
movq mm4, mm2
movq mm5, mm2
punpckldq mm4, mm4
punpckldq mm5, mm5
pfmul mm4, mm6
pfmul mm5, mm7
pfadd mm5, mm3
movq qword ptr [eax + 020h], mm4
movq qword ptr [eax + 028h], mm5
movq mm4, mm2
movq mm5, mm2
punpckhdq mm4, mm4
punpckhdq mm5, mm5
pfmul mm4, mm6
pfmul mm5, mm7
pfadd mm5, mm1
movq qword ptr [eax + 030h], mm4
movq qword ptr [eax + 038h], mm5
mov esp, ebp
mov ebp, dword ptr [esp + 010h]
add esp, 014h
femms
ret 0Ch
.text ends
end
