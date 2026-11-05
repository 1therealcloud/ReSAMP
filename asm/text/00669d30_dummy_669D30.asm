.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_669D30
public loc_669d43
.text segment byte public use32 'CODE'
dummy_669D30:
movzx edx, byte ptr [ecx + 010h]
mov eax, dword ptr [esp + 4]
cmp edx, eax
je short loc_669d43
mov byte ptr [ecx + 010h], al
or byte ptr [ecx + 024h], 2
loc_669d43:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
