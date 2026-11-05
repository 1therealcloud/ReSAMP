.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7bbe18:near
public sub_7bbf4f
.text segment byte public use32 'CODE'
sub_7bbf4f:
sub esp, 024h
mov dword ptr [esp + 020h], ebp
mov ebp, esp
and esp, 0FFFFFFF8h
mov edx, esp
femms
movd mm0, dword ptr [ebp + 038h]
movd mm1, dword ptr [ebp + 03Ch]
pfadd mm0, mm1
movd dword ptr [ebp + 038h], mm0
sub esp, 4
movd dword ptr [esp], mm0
push dword ptr [ebp + 030h]
push dword ptr [ebp + 02Ch]
push edx
call near ptr sub_7bbe18
lea edx, [esp + 010h]
push dword ptr [ebp + 038h]
push dword ptr [ebp + 034h]
push dword ptr [ebp + 02Ch]
push edx
call near ptr sub_7bbe18
movd mm0, dword ptr [ebp + 038h]
movd mm1, dword ptr [ebp + 03Ch]
lea edx, [esp + 010h]
lea ecx, [esp]
pfrcp mm2, mm0
pfrcpit1 mm0, mm2
pfrcpit2 mm0, mm2
pfmul mm0, mm1
sub esp, 0Ch
mov dword ptr [esp + 4], edx
mov dword ptr [esp], ecx
movd dword ptr [esp + 8], mm0
push dword ptr [ebp + 028h]
call near ptr sub_7bbe18
mov eax, dword ptr [ebp + 028h]
femms
mov esp, ebp
mov ebp, dword ptr [esp + 020h]
add esp, 024h
ret 018h
.text ends
end
