.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4B1010
public loc_4b102d
.text segment byte public use32 'CODE'
dummy_4B1010:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 034h]
test eax, eax
je short loc_4b102d
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
cmp eax, 036h
jne short loc_4b102d
mov al, 1
ret 4
loc_4b102d:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
