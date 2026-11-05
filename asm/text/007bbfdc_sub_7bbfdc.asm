.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7bbe18:near
extern unk_881c48:byte
public sub_7bbfdc
.text segment byte public use32 'CODE'
sub_7bbfdc:
sub esp, 030h
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 010h]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], ecx
mov dword ptr [esp], eax
call near ptr sub_7bbe18
sub esp, 010h
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 020h]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], ecx
mov dword ptr [esp], eax
call near ptr sub_7bbe18
sub esp, 010h
movd mm0, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 034h]
movq mm1, mm0
lea edx, [esp + 020h]
pfmul mm0, mm0
lea ecx, [esp + 010h]
pfsub mm1, mm0
mov dword ptr [esp], eax
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], ecx
pfmul mm1, qword ptr ds:[unk_881c48]
movd dword ptr [esp + 0Ch], mm1
call near ptr sub_7bbe18
add esp, 020h
femms
ret 018h
.text ends
end
