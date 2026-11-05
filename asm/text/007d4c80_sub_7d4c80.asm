.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4c80
public loc_7d4c94
.text segment byte public use32 'CODE'
sub_7d4c80:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4c94
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4c94
mov al, byte ptr [eax + 01Ch]
ret
loc_7d4c94:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
