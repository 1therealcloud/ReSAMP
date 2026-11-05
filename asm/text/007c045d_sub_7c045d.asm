.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c30:byte
public sub_7c045d
public loc_7c067c
public loc_7c0737
.text segment byte public use32 'CODE'
sub_7c045d:
mov edx, dword ptr [esp + 0Ch]
sub esp, 040h
movq mm1, qword ptr [edx + 010h]
movq mm2, qword ptr [edx + 020h]
pswapd mm5, mm1
movq mm3, qword ptr [edx + 030h]
pswapd mm4, mm2
movq mm0, qword ptr [edx]
pswapd mm6, mm3
pswapd mm7, mm2
pfmul mm5, mm0
pfmul mm4, mm0
pfmul mm6, mm0
pswapd mm0, mm3
pfmul mm7, mm1
pfnacc mm5, mm4
pfmul mm1, mm0
pfmul mm2, mm0
pfnacc mm6, mm7
pfnacc mm1, mm2
movq mm0, qword ptr [edx + 038h]
movq mm2, mm6
movq mm4, mm1
movq mm7, qword ptr [edx + 028h]
punpckhdq mm2, mm2
movq mm3, mm1
punpckhdq mm4, mm4
pfmul mm2, mm0
punpckldq mm3, mm3
pfmul mm4, qword ptr [edx + 018h]
pfmul mm3, mm7
pfadd mm2, mm4
movq mm4, mm6
pfsub mm2, mm3
movq mm3, mm1
punpckldq mm4, mm4
movq qword ptr [esp + 8], mm2
movq mm2, mm5
punpckhdq mm3, mm3
punpckhdq mm2, mm2
pfmul mm3, qword ptr [edx + 8]
pfmul mm2, mm0
pfmul mm4, mm7
pfsub mm2, mm4
pfadd mm2, mm3
movq qword ptr [esp + 018h], mm2
movq mm2, mm5
movq mm3, mm6
punpckldq mm1, mm1
punpckldq mm2, mm2
punpckldq mm3, mm3
pfmul mm1, qword ptr [edx + 8]
pfmul mm0, mm2
pfmul mm3, qword ptr [edx + 018h]
pfadd mm0, mm1
pfsub mm0, mm3
movq qword ptr [esp + 028h], mm0
punpckhdq mm5, mm5
punpckhdq mm6, mm6
pfmul mm2, mm7
pfmul mm5, qword ptr [edx + 018h]
movq mm0, qword ptr [edx + 8]
pfmul mm6, qword ptr [edx + 8]
pfsub mm2, mm5
pfadd mm2, mm6
movq qword ptr [esp + 038h], mm2
movq mm1, qword ptr [edx + 018h]
movq mm2, qword ptr [edx + 028h]
movq mm3, qword ptr [edx + 038h]
pswapd mm5, mm1
pswapd mm4, mm2
pfmul mm5, mm0
pswapd mm6, mm3
pfmul mm4, mm0
pswapd mm7, mm2
pfmul mm6, mm0
pswapd mm0, mm3
pfnacc mm5, mm4
pfmul mm7, mm1
pfmul mm1, mm0
pfmul mm2, mm0
pfnacc mm6, mm7
pfnacc mm1, mm2
movq mm0, qword ptr [edx + 030h]
movq mm4, mm1
movq mm3, mm1
movq mm7, qword ptr [edx + 020h]
movq mm2, mm6
punpckhdq mm4, mm4
punpckldq mm3, mm3
punpckhdq mm2, mm2
pfmul mm4, qword ptr [edx + 010h]
pfmul mm2, mm0
pfmul mm3, mm7
pfadd mm2, mm4
pfsub mm2, mm3
movq qword ptr [esp], mm2
movq mm3, mm1
movq mm4, mm6
movq mm2, mm5
punpckhdq mm3, mm3
punpckldq mm4, mm4
punpckhdq mm2, mm2
pfmul mm3, qword ptr [edx]
pfmul mm2, mm0
pfmul mm4, mm7
pfsub mm2, mm4
pfadd mm2, mm3
movq qword ptr [esp + 010h], mm2
movq mm4, mm0
movq mm2, mm5
movq mm3, mm6
punpckldq mm1, mm1
punpckldq mm2, mm2
punpckldq mm3, mm3
pfmul mm1, qword ptr [edx]
pfmul mm0, mm2
pfmul mm3, qword ptr [edx + 010h]
pfadd mm0, mm1
pfsub mm0, mm3
movq qword ptr [esp + 020h], mm0
punpckhdq mm5, mm5
punpckhdq mm6, mm6
pfmul mm2, mm7
pfmul mm5, qword ptr [edx + 010h]
pfmul mm6, qword ptr [edx]
pfsub mm2, mm5
pfadd mm2, mm6
movq qword ptr [esp + 030h], mm2
punpckhdq mm0, mm2
punpckldq mm7, mm4
movq mm3, qword ptr [edx]
movq mm1, qword ptr [esp]
db 0Fh,062h,05Ah,010h ; punpckldq mm3, dword ptr [edx + 0x10]
punpckhdq mm1, qword ptr [esp + 010h]
pfmul mm0, mm7
pfmul mm3, mm1
pfnacc mm0, mm3
mov eax, dword ptr [esp + 048h]
pfacc mm0, mm0
test eax, eax
movq mm4, mm0
je short loc_7c067c
movd dword ptr [eax], mm0
loc_7c067c:
pfrcp mm1, mm0
pxor mm3, mm3
punpckldq mm0, mm0
pfcmpeq mm3, mm4
pfrcpit1 mm0, mm1
pfrcpit2 mm0, mm1
movd eax, mm3
pfmul mm0, qword ptr ds:[unk_881c30]
test eax, eax
pswapd mm1, mm0
jne near ptr loc_7c0737
mov eax, dword ptr [esp + 044h]
movq mm2, qword ptr [esp]
movq mm5, qword ptr [esp + 8]
movq mm3, qword ptr [esp + 010h]
movq mm6, qword ptr [esp + 018h]
pfmul mm2, mm1
pfmul mm3, mm0
pfmul mm5, mm1
pfmul mm6, mm0
movq mm4, mm2
movq mm7, mm5
punpckhdq mm2, mm3
punpckldq mm4, mm3
punpckhdq mm5, mm6
punpckldq mm7, mm6
movq qword ptr [eax], mm2
movq qword ptr [eax + 010h], mm4
movq qword ptr [eax + 020h], mm5
movq qword ptr [eax + 030h], mm7
movq mm2, qword ptr [esp + 020h]
movq mm5, qword ptr [esp + 028h]
movq mm3, qword ptr [esp + 030h]
movq mm6, qword ptr [esp + 038h]
pfmul mm2, mm1
pfmul mm3, mm0
pfmul mm5, mm1
pfmul mm6, mm0
movq mm4, mm2
movq mm7, mm5
punpckhdq mm2, mm3
punpckldq mm4, mm3
punpckhdq mm5, mm6
punpckldq mm7, mm6
movq qword ptr [eax + 8], mm2
movq qword ptr [eax + 018h], mm4
movq qword ptr [eax + 028h], mm5
movq qword ptr [eax + 038h], mm7
loc_7c0737:
femms
add esp, 040h
ret 0Ch
.text ends
end
