.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f6a50
public loc_5f6a5e
public loc_5f6a66
public loc_5f6a6e
public loc_5f6a76
public loc_5f6a7e
public loc_5f6a86
public loc_5f6a8e
public loc_5f6a96
.text segment byte public use32 'CODE'
sub_5f6a50:
mov edx, dword ptr [ecx + 4]
xor eax, eax
test edx, edx
je short loc_5f6a5e
mov eax, 1
loc_5f6a5e:
mov edx, dword ptr [ecx + 8]
test edx, edx
je short loc_5f6a66
inc eax
loc_5f6a66:
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_5f6a6e
inc eax
loc_5f6a6e:
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_5f6a76
inc eax
loc_5f6a76:
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_5f6a7e
inc eax
loc_5f6a7e:
mov edx, dword ptr [ecx + 018h]
test edx, edx
je short loc_5f6a86
inc eax
loc_5f6a86:
mov edx, dword ptr [ecx + 01Ch]
test edx, edx
je short loc_5f6a8e
inc eax
loc_5f6a8e:
mov edx, dword ptr [ecx + 020h]
test edx, edx
je short loc_5f6a96
inc eax
loc_5f6a96:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
