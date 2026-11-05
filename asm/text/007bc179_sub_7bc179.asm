.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c4120:near
extern unk_881c78:byte
extern unk_881c88:byte
public sub_7bc179
public loc_7bc204
.text segment byte public use32 'CODE'
sub_7bc179:
mov edx, dword ptr [esp + 8]
sub esp, 0Ch
movq mm0, qword ptr [edx]
movd mm1, dword ptr [edx + 8]
pfmul mm0, mm0
pfmul mm1, mm1
pfadd mm0, mm1
pfacc mm0, mm0
pfrsqrt mm1, mm0
movq mm2, mm1
pfmul mm1, mm1
mov dword ptr [esp + 4], esi
pfrsqit1 mm1, mm0
mov dword ptr [esp + 8], ebx
pfrcpit2 mm1, mm2
movd dword ptr [esp], mm1
pfmul mm0, mm1
call near ptr sub_7c4120
movq mm1, mm0
pand mm0, qword ptr ds:[unk_881c78]
mov edx, dword ptr [esp + 014h]
pfcmpge mm0, qword ptr ds:[unk_881c88]
mov eax, dword ptr [esp + 010h]
punpckhdq mm0, mm0
movd ecx, mm0
movq mm2, qword ptr [edx]
movq mm0, mm1
punpckhdq mm1, mm1
test ecx, 1
pfmul mm1, qword ptr [esp]
movd mm3, dword ptr [edx + 8]
je short loc_7bc204
punpckldq mm1, mm1
pfmul mm3, mm1
pfmul mm2, mm1
loc_7bc204:
punpckldq mm3, mm0
movq qword ptr [eax], mm2
movq qword ptr [eax + 8], mm3
mov esi, dword ptr [esp + 4]
mov ebx, dword ptr [esp + 8]
add esp, 0Ch
femms
ret 8
.text ends
end
