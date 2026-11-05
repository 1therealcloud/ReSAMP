.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c0f5f:near
extern sub_7c4120:near
extern unk_881cd0:byte
public sub_7bbdac
.text segment byte public use32 'CODE'
sub_7bbdac:
sub esp, 018h
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 014h], ebp
mov ebp, esp
and esp, 0FFFFFFF8h
mov edx, esp
femms
push dword ptr [ebp + 020h]
push edx
call near ptr sub_7c0f5f
movd mm0, dword ptr [ebp + 024h]
pfmul mm0, qword ptr ds:[unk_881cd0]
call near ptr sub_7c4120
mov eax, dword ptr [ebp + 01Ch]
movq mm1, qword ptr [esp]
movd mm2, dword ptr [esp + 8]
movq mm3, mm0
punpckhdq mm3, mm3
pfmul mm1, mm3
pfmul mm2, mm3
punpckldq mm2, mm0
movq qword ptr [eax], mm1
movq qword ptr [eax + 8], mm2
femms
mov esp, ebp
mov ebx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 0Ch]
mov ebp, dword ptr [esp + 014h]
add esp, 018h
ret 0Ch
.text ends
end
