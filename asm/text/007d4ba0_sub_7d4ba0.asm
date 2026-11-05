.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4ba0
public loc_7d4bb4
.text segment byte public use32 'CODE'
sub_7d4ba0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4bb4
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4bb4
mov eax, dword ptr [eax + 0Ch]
ret
loc_7d4bb4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
