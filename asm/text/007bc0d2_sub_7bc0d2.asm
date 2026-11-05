.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c3b40:near
extern sub_7c4220:near
extern unk_881c80:byte
extern unk_881c88:byte
extern unk_881c90:byte
extern unk_881cc8:byte
public sub_7bc0d2
public loc_7bc163
.text segment byte public use32 'CODE'
sub_7bc0d2:
sub esp, 0Ch
femms
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
movq mm1, qword ptr [edx]
movq mm2, qword ptr [edx + 8]
movq mm3, mm2
punpckhdq mm3, mm3
movq mm0, mm3
pfcmpge mm3, qword ptr ds:[unk_881cc8]
movd ecx, mm3
test ecx, ecx
jne short loc_7bc163
call near ptr sub_7c3b40
movd dword ptr [esp], mm0
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], ebx
call near ptr sub_7c4220
movq mm3, mm0
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 4]
pand mm3, qword ptr ds:[unk_881c80]
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 8]
pfcmpge mm3, qword ptr ds:[unk_881c88]
movd ecx, mm3
movq mm1, qword ptr [edx]
movq mm2, qword ptr [edx + 8]
test ecx, ecx
je short loc_7bc163
movd mm3, dword ptr [esp]
pfrcp mm4, mm0
punpckldq mm3, mm3
pfrcpit1 mm0, mm4
pfrcpit2 mm0, mm4
pfmul mm3, mm0
pfmul mm1, mm3
pfmul mm2, mm3
loc_7bc163:
pand mm2, qword ptr ds:[unk_881c90]
movq qword ptr [eax], mm1
movq qword ptr [eax + 8], mm2
femms
add esp, 0Ch
ret 8
.text ends
end
