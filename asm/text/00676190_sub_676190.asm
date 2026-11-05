.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_676190
public loc_6761b2
public loc_6761cd
.text segment byte public use32 'CODE'
sub_676190:
mov edx, dword ptr [esp + 4]
movsx ecx, word ptr [edx + 02Ch]
cmp ecx, 0149h
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 018h], ecx
jne short loc_6761b2
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 035h], 1
loc_6761b2:
xor ecx, ecx
cmp byte ptr [eax + 036h], cl
je short loc_6761cd
cmp dword ptr [eax + 018h], 0148h
jne short loc_6761cd
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 035h], 1
loc_6761cd:
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
