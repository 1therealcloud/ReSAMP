.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cc0:byte
public sub_7c23dd
.text segment byte public use32 'CODE'
sub_7c23dd:
push ebx
femms
mov ebx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 8]
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [edx]
movq mm2, qword ptr [ecx + 8]
movq mm3, qword ptr [edx + 8]
movq mm4, mm3
movq mm6, mm2
punpckhdq mm4, mm4
punpckhdq mm6, mm6
movq mm5, mm2
movq mm7, mm3
punpckldq mm5, mm5
punpckldq mm7, mm7
punpckhdq mm5, mm0
punpckhdq mm7, mm1
pfmul mm4, mm5
pfmul mm6, mm7
pfsub mm4, mm6
movq mm5, mm0
punpckhdq mm5, mm2
movq mm6, mm3
punpckldq mm6, mm1
pfmul mm5, mm6
movq mm6, mm1
punpckhdq mm6, mm3
movq mm7, mm2
punpckldq mm7, mm0
pfmul mm6, mm7
pfsub mm5, mm6
movq mm6, mm1
punpckldq mm6, mm6
punpckldq mm2, mm2
punpckhdq mm2, mm0
punpckldq mm3, mm3
punpckldq mm0, mm0
pfmul mm6, mm2
punpckhdq mm3, mm1
pfmul mm0, mm3
pfsub mm6, mm0
movq mm0, qword ptr [ebx]
movq mm1, qword ptr [ebx + 8]
movq mm7, qword ptr ds:[unk_881cc0]
movq mm2, mm4
movq mm3, mm0
punpckldq mm2, mm2
punpckldq mm3, mm3
pxor mm2, mm7
punpckhdq mm0, mm3
pfmul mm2, mm0
movq mm0, mm7
movq mm3, mm4
movq mm7, mm5
punpckhdq mm3, mm3
punpckhdq mm7, mm7
punpckldq mm3, mm5
punpckldq mm7, mm6
pfmul mm3, mm1
pfmul mm7, mm1
pxor mm3, mm0
pxor mm7, mm0
pfacc mm3, mm7
movq mm7, mm0
movq mm0, qword ptr [ebx]
pfsub mm2, mm3
movq qword ptr [eax], mm2
punpckhdq mm4, mm5
pxor mm4, mm7
movq mm2, mm5
psrlq mm7, 020h
punpckldq mm2, mm6
pxor mm2, mm7
punpckhdq mm6, mm6
movq mm3, mm1
punpckldq mm3, mm3
pxor mm6, mm7
punpckhdq mm1, mm3
psllq mm7, 020h
pfmul mm4, mm0
pfmul mm2, mm0
pfmul mm1, mm6
pxor mm4, mm7
pxor mm2, mm7
pfacc mm4, mm2
pfadd mm1, mm4
movq qword ptr [eax + 8], mm1
femms
pop ebx
ret 010h
.text ends
end
