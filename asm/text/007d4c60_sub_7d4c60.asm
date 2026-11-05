.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4c60
public loc_7d4c74
.text segment byte public use32 'CODE'
sub_7d4c60:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4c74
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4c74
mov al, byte ptr [eax + 01Bh]
ret
loc_7d4c74:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
