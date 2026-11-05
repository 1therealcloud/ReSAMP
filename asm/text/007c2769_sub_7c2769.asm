.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881cb0:byte
extern unk_881cc0:byte
public sub_7c2769
.text segment byte public use32 'CODE'
sub_7c2769:
femms
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
movq mm3, qword ptr ds:[unk_881cc0]
movq mm0, qword ptr [edx]
movd mm1, dword ptr [edx + 8]
movq mm2, mm1
movq mm4, mm0
movd mm6, dword ptr [ecx + 8]
punpckldq mm1, mm1
db 0Fh,062h,070h,08h ; punpckldq mm6, dword ptr [eax + 8]
pfsub mm0, qword ptr [eax]
pfsub mm1, mm6
pfsub mm4, qword ptr [ecx]
pxor mm7, mm7
pfsub mm7, mm4
movq mm5, mm0
punpckhdq mm0, mm7
pfmul mm0, mm1
movq mm6, mm7
punpckldq mm6, mm1
punpckhdq mm1, mm3
punpckldq mm1, mm5
pfmul mm1, mm6
pfacc mm0, mm1
pxor mm0, mm3
movq mm1, mm4
punpckldq mm4, mm7
punpckhdq mm1, mm4
pfmul mm1, mm5
pfacc mm1, mm1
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
mov eax, dword ptr [esp + 4]
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [edx]
pfmul mm1, mm2
pfacc mm0, mm0
pfadd mm0, mm1
punpckldq mm5, mm0
pxor mm5, mm3
movq qword ptr [eax], mm4
movq qword ptr [eax + 8], mm5
femms
ret 010h
.text ends
end
