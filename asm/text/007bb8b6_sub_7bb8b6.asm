.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c30:byte
extern unk_881c60:byte
extern unk_881ca8:byte
public sub_7bb8b6
public loc_7bb987
public loc_7bba00
public loc_7bba74
.text segment byte public use32 'CODE'
sub_7bb8b6:
mov edx, dword ptr [esp + 8]
movq mm0, qword ptr [edx]
pxor mm6, mm6
movd mm4, dword ptr [edx + 014h]
movq mm1, mm0
movq mm2, mm0
movq mm3, mm0
pfadd mm0, mm4
movd mm5, dword ptr [edx + 028h]
pfsub mm1, mm4
pfsubr mm2, mm4
pfsubr mm3, mm5
pfadd mm0, mm5
pfsub mm1, mm5
pfsub mm2, mm5
movq mm5, qword ptr [edx + 020h]
pfsub mm3, mm4
punpckldq mm0, mm2
movq mm7, mm2
punpckldq mm6, mm1
punpckldq mm7, mm1
punpckldq mm3, mm3
pfcmpge mm6, mm0
pfcmpge mm7, mm3
packssdw mm6, mm7
packsswb mm6, mm6
movd ecx, mm6
test ecx, 1
movq mm6, mm5
mov eax, ecx
jne short loc_7bb987
pfadd mm0, qword ptr ds:[unk_881c30]
movd mm3, dword ptr [edx + 018h]
movd mm7, dword ptr [edx + 8]
pfrsqrt mm4, mm0
punpckldq mm3, mm5
punpckldq mm7, mm7
movq mm2, mm4
punpckldq mm0, mm0
pfmul mm4, mm4
punpckhdq mm5, mm7
movd mm6, dword ptr [edx + 010h]
pfrsqit1 mm4, mm0
punpckhdq mm1, mm1
pfsub mm3, mm5
pfrcpit2 mm4, mm2
pfsub mm1, mm6
pfmul mm4, qword ptr ds:[unk_881ca8]
mov eax, dword ptr [esp + 4]
pfmul mm0, mm4
pfmul mm1, mm4
pfmul mm3, mm4
punpckldq mm1, mm0
movq qword ptr [eax], mm3
movq qword ptr [eax + 8], mm1
femms
ret 8
loc_7bb987:
and eax, 0FF00FF00h
cmp eax, 0FF00FF00h
mov eax, dword ptr [esp + 4]
jne short loc_7bba00
pfadd mm1, qword ptr ds:[unk_881c30]
punpckhdq mm2, mm2
pfrsqrt mm4, mm1
movd mm3, dword ptr [edx + 010h]
movq mm0, mm4
pfmul mm4, mm4
punpckldq mm1, mm1
db 0Fh,062h,06Ah,018h ; punpckldq mm5, dword ptr [edx + 0x18]
pfsub mm3, mm2
pfrsqit1 mm4, mm1
movd mm7, dword ptr [edx + 8]
punpckhdq mm6, mm6
pfrcpit2 mm4, mm0
punpckldq mm7, mm6
pfmul mm4, qword ptr ds:[unk_881ca8]
pxor mm7, qword ptr ds:[unk_881c60]
pfmul mm1, mm4
pfadd mm5, mm7
pfmul mm3, mm4
mov eax, dword ptr [esp + 4]
pfmul mm5, mm4
punpckldq mm1, mm3
movq qword ptr [eax + 8], mm5
movq qword ptr [eax], mm1
femms
ret 8
loc_7bba00:
test ecx, 010000h
mov eax, dword ptr [esp + 4]
je short loc_7bba74
pfadd mm2, qword ptr ds:[unk_881c30]
punpckhdq mm1, mm1
movq mm6, mm5
pfrsqrt mm4, mm2
movd mm3, dword ptr [edx + 018h]
punpckhdq mm6, mm6
movq mm0, mm4
pfmul mm4, mm4
punpckldq mm2, mm2
db 0Fh,062h,072h,08h ; punpckldq mm6, dword ptr [edx + 8]
punpckldq mm3, mm5
pfrsqit1 mm4, mm2
movd mm7, dword ptr [edx + 010h]
pfrcpit2 mm4, mm0
pxor mm6, qword ptr ds:[unk_881c60]
pfadd mm1, mm7
pfmul mm4, qword ptr ds:[unk_881ca8]
pfadd mm3, mm6
pfmul mm1, mm4
pfmul mm2, mm4
pfmul mm3, mm4
punpckldq mm1, mm2
movq qword ptr [eax + 8], mm3
movq qword ptr [eax], mm1
femms
ret 8
loc_7bba74:
pfadd mm3, qword ptr ds:[unk_881c30]
punpckhdq mm1, mm1
pfrsqrt mm2, mm3
movd mm4, dword ptr [edx + 8]
punpckhdq mm6, mm6
movq mm0, mm2
pfmul mm2, mm2
punpckldq mm3, mm3
db 0Fh,062h,06Ah,018h ; punpckldq mm5, dword ptr [edx + 0x18]
punpckldq mm4, mm6
pfrsqit1 mm2, mm3
movd mm7, dword ptr [edx + 010h]
pfrcpit2 mm2, mm0
pfsub mm1, mm7
pfadd mm5, mm4
pfmul mm2, qword ptr ds:[unk_881ca8]
pfmul mm3, mm2
pfmul mm1, mm2
pfmul mm5, mm2
punpckldq mm3, mm1
movq qword ptr [eax], mm5
movq qword ptr [eax + 8], mm3
femms
ret 8
.text ends
end
