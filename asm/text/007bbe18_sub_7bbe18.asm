.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c3a40:near
extern sub_7c4220:near
extern unk_881cc8:byte
extern unk_881d10:byte
extern unk_881d28:byte
public sub_7bbe18
public loc_7bbf03
.text segment byte public use32 'CODE'
sub_7bbe18:
femms
sub esp, 018h
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 010h], esi
movd mm0, dword ptr ds:[unk_881cc8]
movq mm1, qword ptr [ecx]
pfmul mm1, qword ptr [edx]
movq mm2, qword ptr [ecx + 8]
pfmul mm2, qword ptr [edx + 8]
pfadd mm1, mm2
pxor mm7, mm7
movd mm4, dword ptr [esp + 028h]
pfsub mm0, mm4
pfacc mm1, mm1
pfcmpge mm7, mm1
movq mm6, qword ptr ds:[unk_881d28]
pand mm7, qword ptr ds:[unk_881d10]
pxor mm1, mm7
pfcmpge mm6, mm1
movd eax, mm6
movq mm3, mm1
pfmul mm3, mm3
pfsubr mm3, qword ptr ds:[unk_881cc8]
test eax, eax
je short loc_7bbf03
pfrsqrt mm4, mm3
movq mm2, mm4
movd dword ptr [esp + 0Ch], mm7
pfmul mm2, mm4
pfrsqit1 mm3, mm2
pfrcpit2 mm3, mm4
pfrcp mm2, mm3
movq mm4, mm3
pfrcpit1 mm4, mm2
pfrcpit2 mm4, mm2
movd dword ptr [esp], mm0
movd dword ptr [esp + 4], mm3
movq mm0, mm1
movq mm1, mm4
call near ptr sub_7c3a40
movd mm1, dword ptr [esp + 028h]
movd dword ptr [esp + 8], mm0
pfmul mm0, mm1
call near ptr sub_7c4220
movd dword ptr [esp + 028h], mm0
movd mm1, dword ptr [esp]
movd mm0, dword ptr [esp + 8]
pfmul mm0, mm1
call near ptr sub_7c4220
movd mm4, dword ptr [esp + 028h]
movd mm1, dword ptr [esp + 4]
movd mm7, dword ptr [esp + 0Ch]
pfmul mm0, mm1
pfmul mm4, mm1
loc_7bbf03:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
pxor mm4, mm7
punpckldq mm0, mm0
punpckldq mm4, mm4
movq mm5, mm0
movq mm6, mm4
pfmul mm0, qword ptr [ecx]
pfmul mm4, qword ptr [edx]
pfmul mm5, qword ptr [ecx + 8]
pfmul mm6, qword ptr [edx + 8]
pfadd mm0, mm4
pfadd mm5, mm6
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm5
femms
mov ebx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 010h]
add esp, 018h
ret 010h
.text ends
end
