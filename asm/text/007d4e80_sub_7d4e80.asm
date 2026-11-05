.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4e80
public loc_7d4e94
.text segment byte public use32 'CODE'
sub_7d4e80:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4e94
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4e94
add eax, 020h
ret
loc_7d4e94:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
