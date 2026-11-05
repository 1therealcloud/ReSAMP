.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c15ea
.text segment byte public use32 'CODE'
sub_7c15ea:
femms
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
movq mm0, qword ptr [eax]
movq mm1, mm0
punpckldq mm0, mm0
punpckhdq mm1, mm1
movd mm2, dword ptr [eax + 8]
punpckldq mm2, mm2
movq mm3, mm0
pfmul mm0, qword ptr [edx]
movq mm4, mm1
pfmul mm1, qword ptr [edx + 010h]
movq mm5, mm2
pfmul mm2, qword ptr [edx + 020h]
pfadd mm0, qword ptr [edx + 030h]
pfmul mm3, qword ptr [edx + 8]
pfadd mm1, mm2
pfmul mm4, qword ptr [edx + 018h]
pfmul mm5, qword ptr [edx + 028h]
pfadd mm3, qword ptr [edx + 038h]
pfadd mm0, mm1
pfadd mm4, mm5
pfadd mm3, mm4
movq mm5, mm3
punpckhdq mm5, mm5
pfrcp mm4, mm5
pfrcpit1 mm5, mm4
pfrcpit2 mm5, mm4
pfmul mm0, mm5
pfmul mm3, mm5
movq qword ptr [ecx], mm0
movd dword ptr [ecx + 8], mm3
femms
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
