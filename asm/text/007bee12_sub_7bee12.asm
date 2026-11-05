.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c0f5f:near
extern sub_7c4120:near
extern unk_881c40:byte
public sub_7bee12
.text segment byte public use32 'CODE'
sub_7bee12:
push ebp
mov ebp, esp
sub esp, 018h
mov edx, dword ptr [ebp + 0Ch]
and esp, 0FFFFFFF8h
lea eax, [esp]
movq mm0, qword ptr [edx]
movd mm1, dword ptr [edx + 8]
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], ebx
movq qword ptr [esp], mm0
movd dword ptr [esp + 8], mm1
push eax
push eax
call near ptr sub_7c0f5f
movd mm0, dword ptr [ebp + 010h]
call near ptr sub_7c4120
movq mm7, mm0
movq mm1, mm0
pfsubr mm0, qword ptr ds:[unk_881c40]
punpckhdq mm7, mm7
movq mm2, qword ptr [esp]
movd mm3, dword ptr [esp + 8]
movq mm4, mm2
movq mm5, mm3
movd dword ptr [esp + 0Ch], mm7
movq mm7, mm3
punpckldq mm3, mm3
movq mm6, mm2
mov esi, dword ptr [esp + 010h]
punpckhdq mm2, mm3
pfmul mm3, mm4
punpckldq mm0, mm0
pfmul mm2, mm4
punpckldq mm1, mm1
pfmul mm2, mm0
mov eax, dword ptr [ebp + 8]
pfmul mm3, mm0
pfmul mm4, mm4
pfmul mm5, mm5
pfmul mm4, mm0
mov ebx, dword ptr [esp + 014h]
pfmul mm5, mm0
pfadd mm4, mm1
pfadd mm5, mm1
movd mm1, dword ptr [esp + 0Ch]
pxor mm0, mm0
punpckldq mm1, mm1
pfmul mm6, mm1
punpckldq mm5, mm0
pfmul mm7, mm1
movq qword ptr [eax + 030h], mm0
punpckldq mm7, mm6
movq mm1, mm2
punpckhdq mm6, mm6
movq qword ptr [eax + 028h], mm5
pfsub mm2, mm7
pfadd mm1, mm7
movq mm7, mm3
pfsub mm3, mm6
movq mm5, mm4
punpckldq mm4, mm1
punpckldq mm3, mm0
punpckhdq mm1, mm0
movq qword ptr [eax], mm4
punpckldq mm7, mm7
movq qword ptr [eax + 8], mm3
punpckhdq mm0, qword ptr ds:[unk_881c40]
pfadd mm7, mm6
movq qword ptr [eax + 018h], mm1
punpckhdq mm5, mm5
movq qword ptr [eax + 038h], mm0
punpckhdq mm7, mm2
punpckldq mm2, mm5
movq qword ptr [eax + 020h], mm7
movq qword ptr [eax + 010h], mm2
mov esp, ebp
pop ebp
femms
ret 0Ch
.text ends
end
