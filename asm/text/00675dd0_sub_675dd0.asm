.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_675dd0
public loc_675df2
public loc_675e0d
.text segment byte public use32 'CODE'
sub_675dd0:
mov edx, dword ptr [esp + 4]
movsx ecx, word ptr [edx + 02Ch]
cmp ecx, 0158h
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 018h], ecx
jne short loc_675df2
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 029h], 1
loc_675df2:
xor ecx, ecx
cmp byte ptr [eax + 02Ah], cl
je short loc_675e0d
cmp dword ptr [eax + 018h], 0157h
jne short loc_675e0d
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 029h], 1
loc_675e0d:
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
