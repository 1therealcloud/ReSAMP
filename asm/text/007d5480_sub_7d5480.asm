.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5480
public loc_7d54a9
.text segment byte public use32 'CODE'
sub_7d5480:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d54a9
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d54a9
test byte ptr [eax + 8], 2
je short loc_7d54a9
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d54a9
add eax, 044h
mov dword ptr [ecx], eax
mov eax, 2
ret
loc_7d54a9:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
