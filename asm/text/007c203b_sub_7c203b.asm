.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c203b
.text segment byte public use32 'CODE'
sub_7c203b:
femms
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
movq mm0, qword ptr [eax]
movq mm1, mm0
punpckldq mm0, mm0
punpckhdq mm1, mm1
movq mm3, mm0
pfmul mm0, qword ptr [edx]
movq mm4, mm1
pfmul mm1, qword ptr [edx + 010h]
pfadd mm0, qword ptr [edx + 030h]
pfmul mm3, qword ptr [edx + 8]
pfmul mm4, qword ptr [edx + 018h]
pfadd mm0, mm1
pfadd mm3, qword ptr [edx + 038h]
pfadd mm3, mm4
movq qword ptr [ecx], mm0
movq qword ptr [ecx + 8], mm3
femms
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
