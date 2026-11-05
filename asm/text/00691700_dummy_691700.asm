.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_691700
public loc_691716
.text segment byte public use32 'CODE'
dummy_691700:
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_691716
cmp byte ptr [ecx + 019h], 010h
jne short loc_691716
cmp byte ptr [ecx + 018h], 6
jne short loc_691716
mov al, 1
ret
loc_691716:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
