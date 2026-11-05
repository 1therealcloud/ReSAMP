.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_454920
public loc_454936
.text segment byte public use32 'CODE'
dummy_454920:
mov eax, dword ptr [esp + 4]
cmp eax, 3
je short loc_454936
cmp eax, 4
je short loc_454936
cmp eax, 5
je short loc_454936
xor eax, eax
ret
loc_454936:
mov eax, 1
ret
db 090h,090h,090h,090h
.text ends
end
