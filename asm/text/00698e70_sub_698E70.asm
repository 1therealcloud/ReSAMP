.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_698E70
public loc_698e88
public loc_698e99
public loc_698e9f
.text segment byte public use32 'CODE'
_sub_698E70:
movsx eax, byte ptr [ecx]
sub eax, 0
je short loc_698e9f
sub eax, 2
je short loc_698e88
mov edx, dword ptr [ecx + 014h]
xor eax, eax
test edx, edx
sete al
ret
loc_698e88:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_698e99
mov eax, dword ptr [ecx + 018h]
test eax, eax
jne short loc_698e99
xor eax, eax
ret
loc_698e99:
mov eax, 1
ret
loc_698e9f:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
