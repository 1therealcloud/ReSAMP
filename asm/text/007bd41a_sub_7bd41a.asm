.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c40:byte
public sub_7bd41a
.text segment byte public use32 'CODE'
sub_7bd41a:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [ecx + 8]
movq mm2, mm0
movq mm3, mm0
pfadd mm0, mm0
movq mm4, mm1
movq mm7, mm1
pfadd mm1, mm1
punpckhdq mm2, mm2
movq mm5, mm0
punpckhdq mm4, mm4
pfmul mm3, mm0
punpckldq mm1, mm0
punpckldq mm7, mm7
pfmul mm5, mm4
movq mm6, mm1
pfmul mm7, mm1
pfmul mm1, mm2
pxor mm0, mm0
pfmul mm6, mm4
movq mm2, mm1
punpckhdq mm1, mm7
punpckldq mm7, mm7
punpckldq mm6, mm6
movq qword ptr [eax + 030h], mm0
pfadd mm7, mm3
pfacc mm3, mm3
movq mm4, mm1
punpckhdq mm6, mm5
pfsubr mm3, qword ptr ds:[unk_881c40]
pfsubr mm7, qword ptr ds:[unk_881c40]
punpckldq mm3, mm0
pfadd mm1, mm6
movq qword ptr [eax + 028h], mm3
pfsub mm4, mm6
movq mm3, mm2
pfadd mm2, mm5
pfsub mm3, mm5
movq mm5, mm4
punpckldq mm2, mm0
movq mm6, mm1
punpckldq mm4, mm7
punpckldq mm1, mm1
movq qword ptr [eax + 018h], mm2
punpckhdq mm5, mm0
db 0Fh,062h,05h ; punpckldq mm0, dword ptr [0x881c40]
dd offset unk_881c40
movq qword ptr [eax + 8], mm5
punpckhdq mm6, mm6
movq qword ptr [eax + 010h], mm4
punpckhdq mm7, mm1
punpckldq mm6, mm3
movq qword ptr [eax], mm7
movq qword ptr [eax + 020h], mm6
movq qword ptr [eax + 038h], mm0
femms
ret 8
.text ends
end
