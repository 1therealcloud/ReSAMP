.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4d20
public loc_7d4d47
public loc_7d4d49
.text segment byte public use32 'CODE'
sub_7d4d20:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4d47
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_7d4d47
mov al, byte ptr [ecx + 8]
test al, al
jns short loc_7d4d47
cmp byte ptr [ecx + 078h], 1
jne short loc_7d4d47
mov eax, dword ptr [ecx + 070h]
mov edx, dword ptr [ecx + 074h]
cmp eax, edx
je short loc_7d4d49
loc_7d4d47:
xor eax, eax
loc_7d4d49:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
