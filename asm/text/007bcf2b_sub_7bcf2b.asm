.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7bcf2b
.text segment byte public use32 'CODE'
sub_7bcf2b:
mov eax, dword ptr [esp + 4]
movq mm2, qword ptr [eax + 020h]
movq mm1, qword ptr [eax + 028h]
movq mm0, qword ptr [eax + 024h]
punpckhdq mm1, mm1
punpckldq mm2, mm2
movq mm5, qword ptr [eax + 030h]
movq mm4, qword ptr [eax + 038h]
movq mm3, qword ptr [eax + 034h]
punpckhdq mm4, mm4
punpckldq mm5, mm5
pfmul mm4, mm0
pfmul mm1, mm3
pfsub mm4, mm1
pfmul mm2, qword ptr [eax + 038h]
pfmul mm5, qword ptr [eax + 028h]
pfsub mm2, mm5
pfmul mm3, qword ptr [eax + 020h]
pfmul mm0, qword ptr [eax + 030h]
pfsub mm3, mm0
movq mm0, mm2
punpckhdq mm0, mm0
punpckldq mm0, mm4
movq mm1, mm3
punpckhdq mm1, mm4
movq mm5, mm3
punpckldq mm5, mm2
movq mm6, qword ptr [eax + 018h]
movq mm7, mm6
punpckhdq mm6, mm6
pfmul mm4, qword ptr [eax + 010h]
pfmul mm3, mm6
pfadd mm4, mm3
movq mm3, qword ptr [eax + 014h]
pfmul mm0, mm3
pfsub mm4, mm0
movq mm0, qword ptr [eax + 010h]
punpckldq mm0, mm0
movq mm6, qword ptr [eax + 8]
db 0Fh,062h,030h ; punpckldq mm6, dword ptr [eax]
pfmul mm4, mm6
movq mm6, qword ptr [eax + 8]
punpckhdq mm6, qword ptr [eax]
pfmul mm5, mm7
pfmul mm2, mm3
pfmul mm1, mm0
pfadd mm1, mm5
pfsub mm1, mm2
pfmul mm1, mm6
pfsub mm4, mm1
pfacc mm4, mm4
movd dword ptr [esp + 4], mm4
femms
fld dword ptr [esp + 4]
ret 4
.text ends
end
