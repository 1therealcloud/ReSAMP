.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_420950
public loc_42096b
.text segment byte public use32 'CODE'
sub_420950:
mov dx, word ptr [ecx]
mov eax, dword ptr [esp + 4]
cmp dx, word ptr [eax]
jne short loc_42096b
mov cx, word ptr [ecx + 2]
cmp cx, word ptr [eax + 2]
jne short loc_42096b
xor eax, eax
ret 4
loc_42096b:
mov eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
