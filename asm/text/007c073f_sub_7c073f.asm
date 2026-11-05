.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c073f
public loc_7c0962
.text segment byte public use32 'CODE'
sub_7c073f:
femms
sub esp, 044h
mov edx, dword ptr [esp + 050h]
mov dword ptr [esp + 040h], ebp
mov ebp, esp
and esp, 0FFFFFFF8h
movq mm0, qword ptr [edx]
movq mm1, qword ptr [edx + 010h]
movq mm3, qword ptr [edx + 028h]
movq mm4, qword ptr [edx + 038h]
movq mm2, mm0
punpckldq mm0, mm1
punpckhdq mm2, mm1
movq mm5, mm3
movq qword ptr [esp], mm0
movq qword ptr [esp + 010h], mm2
movq mm6, qword ptr [edx + 8]
punpckldq mm3, mm4
movq mm7, qword ptr [edx + 018h]
movq mm0, qword ptr [edx + 020h]
punpckhdq mm5, mm4
movq mm1, mm6
movq qword ptr [esp + 028h], mm3
movq qword ptr [esp + 038h], mm5
mov ecx, dword ptr [ebp + 04Ch]
cmp ecx, dword ptr [ebp + 048h]
punpckldq mm6, mm7
movq mm4, qword ptr [edx + 030h]
movq mm2, mm0
punpckhdq mm1, mm7
movq qword ptr [esp + 020h], mm6
punpckhdq mm0, mm4
punpckldq mm2, mm4
movq qword ptr [esp + 030h], mm1
movq qword ptr [esp + 018h], mm0
movq qword ptr [esp + 8], mm2
je near ptr loc_7c0962
mov eax, dword ptr [ebp + 048h]
movq mm0, qword ptr [esp]
movq mm1, qword ptr [esp + 8]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm4
movq mm0, qword ptr [esp + 010h]
movq mm1, qword ptr [esp + 018h]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [eax + 010h], mm0
movq qword ptr [eax + 018h], mm4
movq mm0, qword ptr [esp + 020h]
movq mm1, qword ptr [esp + 028h]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [eax + 020h], mm0
movq qword ptr [eax + 028h], mm4
movq mm0, qword ptr [esp + 030h]
movq mm1, qword ptr [esp + 038h]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [eax + 030h], mm0
movq qword ptr [eax + 038h], mm4
mov esp, ebp
mov ebp, dword ptr [esp + 040h]
add esp, 044h
femms
ret 0Ch
loc_7c0962:
mov eax, dword ptr [ebp + 048h]
movq mm0, qword ptr [esp]
movq mm1, qword ptr [esp + 8]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [esp], mm0
movq qword ptr [esp + 8], mm4
movq mm0, qword ptr [esp + 010h]
movq mm1, qword ptr [esp + 018h]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [esp + 010h], mm0
movq qword ptr [esp + 018h], mm4
movq mm0, qword ptr [esp + 020h]
movq mm1, qword ptr [esp + 028h]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [esp + 020h], mm0
movq qword ptr [esp + 028h], mm4
movq mm0, qword ptr [esp + 030h]
movq mm1, qword ptr [esp + 038h]
movq mm2, mm0
movq mm3, mm1
movq mm4, mm0
movq mm5, mm1
pfmul mm0, qword ptr [ecx]
pfmul mm1, qword ptr [ecx + 8]
movq mm6, mm2
movq mm7, mm3
pfmul mm2, qword ptr [ecx + 010h]
pfmul mm3, qword ptr [ecx + 018h]
pfmul mm4, qword ptr [ecx + 020h]
pfmul mm5, qword ptr [ecx + 028h]
pfmul mm6, qword ptr [ecx + 030h]
pfmul mm7, qword ptr [ecx + 038h]
pfacc mm0, mm2
pfacc mm1, mm3
pfacc mm4, mm6
pfacc mm5, mm7
pfadd mm0, mm1
pfadd mm4, mm5
movq qword ptr [eax + 030h], mm0
movq qword ptr [eax + 038h], mm4
movq mm0, qword ptr [esp]
movq mm1, qword ptr [esp + 8]
movq mm2, qword ptr [esp + 010h]
movq mm3, qword ptr [esp + 018h]
movq mm4, qword ptr [esp + 020h]
movq mm5, qword ptr [esp + 028h]
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm1
movq qword ptr [eax + 010h], mm2
movq qword ptr [eax + 018h], mm3
movq qword ptr [eax + 020h], mm4
movq qword ptr [eax + 028h], mm5
mov esp, ebp
mov ebp, dword ptr [esp + 040h]
add esp, 044h
femms
ret 0Ch
.text ends
end
