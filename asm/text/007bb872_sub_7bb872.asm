.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c3b40:near
extern unk_881c48:byte
public sub_7bb872
public loc_7bb893
public loc_7bb8ae
.text segment byte public use32 'CODE'
sub_7bb872:
sub esp, 8
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
movq mm5, qword ptr [ecx]
movq mm0, qword ptr [ecx + 8]
test edx, edx
mov ecx, dword ptr [esp + 014h]
je short loc_7bb893
movq qword ptr [edx], mm5
movd dword ptr [edx + 8], mm0
loc_7bb893:
test ecx, ecx
punpckhdq mm0, mm0
je short loc_7bb8ae
call near ptr sub_7c3b40
mov ecx, dword ptr [esp + 014h]
pfmul mm0, qword ptr ds:[unk_881c48]
movd dword ptr [ecx], mm0
loc_7bb8ae:
add esp, 8
femms
ret 0Ch
.text ends
end
