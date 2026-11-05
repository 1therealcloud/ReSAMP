.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c40:byte
extern unk_881c50:byte
extern unk_881c60:byte
extern unk_881ca8:byte
public sub_7c2648
.text segment byte public use32 'CODE'
sub_7c2648:
movd mm0, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 8]
movq mm1, mm0
punpckldq mm0, mm0
pfmul mm0, mm0
db 0Fh,062h,0Dh ; punpckldq mm1, dword ptr [0x881c40]
dd offset unk_881c40
pfmul mm0, mm1
movq mm3, mm1
pfmul mm1, mm1
pxor mm7, mm7
pfsub mm0, mm1
punpckldq mm1, mm1
movq mm4, mm0
punpckldq mm3, mm3
pfmul mm0, qword ptr ds:[unk_881c50]
movq mm5, mm0
punpckldq mm0, mm4
pxor mm3, qword ptr ds:[unk_881c60]
punpckhdq mm5, mm7
pfadd mm1, mm3
pfsub mm1, mm0
mov ecx, dword ptr [esp + 0Ch]
pfsub mm0, mm5
movq mm2, mm1
punpckhdq mm1, mm1
movq mm3, mm0
punpckldq mm0, mm0
mov eax, dword ptr [esp + 010h]
punpckldq mm2, mm2
movq mm4, mm1
pfmul mm1, qword ptr [edx]
punpckhdq mm3, mm3
movq mm5, mm0
pfmul mm0, qword ptr [ecx]
movq mm6, mm2
pfmul mm2, qword ptr [eax]
movq mm7, mm3
pfmul mm4, qword ptr [edx + 8]
mov edx, dword ptr [esp + 014h]
pfmul mm5, qword ptr [ecx + 8]
pfadd mm0, mm1
pfmul mm6, qword ptr [eax + 8]
mov eax, dword ptr [esp + 4]
pfadd mm4, mm5
pfadd mm0, mm2
pfmul mm3, qword ptr [edx]
movq mm1, qword ptr ds:[unk_881ca8]
pfadd mm0, mm3
pfmul mm7, qword ptr [edx + 8]
pfadd mm4, mm6
pfmul mm0, mm1
pfadd mm4, mm7
movq qword ptr [eax], mm0
pfmul mm4, mm1
movq qword ptr [eax + 8], mm4
femms
ret 018h
.text ends
end
