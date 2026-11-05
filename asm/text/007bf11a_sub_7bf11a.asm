.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c90:byte
extern unk_881cb0:byte
extern unk_881cb8:byte
extern unk_881cc0:byte
extern unk_881d08:byte
extern unk_881d10:byte
public sub_7bf11a
.text segment byte public use32 'CODE'
sub_7bf11a:
femms
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
movq mm0, qword ptr [eax]
movd mm1, dword ptr [eax + 8]
pfsubr mm0, qword ptr [ecx]
movd mm2, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 010h]
pfsubr mm1, mm2
movq mm6, mm0
movq mm7, mm1
psllq mm7, 020h
pfmul mm6, mm6
pfmul mm7, mm7
pfadd mm6, mm7
pfacc mm6, mm6
movq mm5, mm6
pfrsqrt mm4, mm6
pfcmpgt mm5, qword ptr ds:[unk_881cb0]
movq mm7, mm4
pfmul mm7, mm4
pfrsqit1 mm6, mm7
pand mm0, mm5
pand mm1, mm5
pfrcpit2 mm6, mm4
pfmul mm0, mm6
pfmul mm1, mm6
movq mm2, qword ptr [edx]
movd mm3, dword ptr [edx + 8]
movq mm7, qword ptr ds:[unk_881cc0]
movq mm4, mm1
movq mm5, mm2
punpckhdq mm5, mm0
punpckldq mm4, mm3
pfmul mm4, mm5
pxor mm4, mm7
movq mm5, mm3
movq mm6, mm0
punpckldq mm5, mm2
punpckldq mm6, mm1
pfmul mm5, mm6
pxor mm5, mm7
pfacc mm4, mm5
movq mm5, mm0
movq mm6, mm0
punpckldq mm6, mm5
punpckhdq mm5, mm6
pfmul mm5, mm2
pxor mm5, mm7
pfacc mm5, mm5
movq mm2, mm4
movq mm3, mm5
movq mm6, mm2
movq mm7, mm3
psllq mm7, 020h
pfmul mm6, mm6
pfmul mm7, mm7
pfadd mm6, mm7
pfacc mm6, mm6
movq mm5, mm6
pfrsqrt mm4, mm6
pfcmpgt mm5, qword ptr ds:[unk_881cb0]
movq mm7, mm4
pfmul mm7, mm4
pfrsqit1 mm6, mm7
pand mm2, mm5
pand mm3, mm5
pfrcpit2 mm6, mm4
pfmul mm2, mm6
pfmul mm3, mm6
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
movq mm7, qword ptr ds:[unk_881cc0]
movq mm4, mm3
movq mm5, mm0
punpckhdq mm5, mm2
punpckldq mm4, mm1
pfmul mm4, mm5
pxor mm4, mm7
movq mm5, mm1
movq mm6, mm2
punpckldq mm5, mm0
punpckldq mm6, mm3
pfmul mm5, mm6
pxor mm5, mm7
pfacc mm4, mm5
movq mm5, mm2
movq mm6, mm2
punpckldq mm6, mm5
punpckhdq mm5, mm6
pfmul mm5, mm0
pxor mm5, mm7
pfacc mm5, mm5
movq mm6, mm2
punpckldq mm6, mm4
movq mm7, mm0
pand mm7, qword ptr ds:[unk_881c90]
movq qword ptr [eax], mm6
movq qword ptr [eax + 8], mm7
movq mm6, mm2
punpckhdq mm6, mm4
movq mm7, mm0
psrlq mm7, 020h
movq qword ptr [eax + 010h], mm6
movq qword ptr [eax + 018h], mm7
movq mm6, mm3
punpckldq mm6, mm5
pand mm1, qword ptr ds:[unk_881c90]
movq qword ptr [eax + 020h], mm6
movq qword ptr [eax + 028h], mm1
movq mm6, qword ptr [ecx]
movd mm7, dword ptr [ecx + 8]
pfmul mm2, mm6
pfmul mm3, mm7
pfacc mm2, mm2
pfadd mm2, mm3
pfmul mm4, mm6
pfmul mm5, mm7
pfacc mm4, mm4
pfadd mm4, mm5
pfmul mm0, mm6
pfmul mm1, mm7
pfacc mm0, mm0
pfadd mm0, mm1
punpckldq mm2, mm4
db 0Fh,062h,05h ; punpckldq mm0, dword ptr [0x881d08]
dd offset unk_881d08
pxor mm2, qword ptr ds:[unk_881d10]
pxor mm0, qword ptr ds:[unk_881cb8]
movq qword ptr [eax + 030h], mm2
movq qword ptr [eax + 038h], mm0
femms
ret 010h
.text ends
end
