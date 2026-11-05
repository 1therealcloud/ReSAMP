.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c40:byte
public sub_7bd4ec
.text segment byte public use32 'CODE'
sub_7bd4ec:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [ecx]
movq mm1, qword ptr [ecx + 8]
pswapd mm3, mm0
movq mm6, mm0
movq mm2, mm0
pfadd mm0, mm0
movq mm4, mm1
punpckhdq mm6, mm1
pfadd mm1, mm1
movq mm5, mm0
pfmul mm0, mm2
punpckldq mm5, mm1
pfmul mm2, mm1
pfmul mm3, mm1
pfmul mm1, mm4
pfmul mm6, mm5
movq mm4, mm0
pfsubr mm0, qword ptr ds:[unk_881c40]
movq mm5, mm1
punpckldq mm1, mm1
pfpnacc mm3, mm3
pfacc mm4, mm4
pfpnacc mm6, mm6
pfpnacc mm2, mm2
pfsub mm0, mm1
pswapd mm5, mm2
pfsubr mm4, qword ptr ds:[unk_881c40]
pxor mm7, mm7
movq mm1, mm0
movq qword ptr [eax + 030h], mm7
punpckldq mm5, mm3
punpckldq mm2, mm7
punpckhdq mm4, mm7
punpckhdq mm0, mm6
movq qword ptr [eax + 020h], mm5
punpckhdq mm3, mm7
movq qword ptr [eax + 8], mm2
punpckldq mm6, mm1
movq qword ptr [eax + 028h], mm4
db 0Fh,062h,03Dh ; punpckldq mm7, dword ptr [0x881c40]
dd offset unk_881c40
movq qword ptr [eax], mm0
movq qword ptr [eax + 010h], mm6
movq qword ptr [eax + 018h], mm3
movq qword ptr [eax + 038h], mm7
femms
ret 8
.text ends
end
