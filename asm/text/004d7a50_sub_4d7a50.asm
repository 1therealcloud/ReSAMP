.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d7a50
public loc_4d7a6b
.text segment byte public use32 'CODE'
sub_4d7a50:
movzx edx, word ptr [esp + 4]
cmp dword ptr [ecx + 03Ch], edx
je short loc_4d7a6b
mov eax, dword ptr [ecx + 8]
test eax, eax
mov dword ptr [ecx + 03Ch], edx
je short loc_4d7a6b
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 044h]
loc_4d7a6b:
ret 4
db 090h,090h
.text ends
end
