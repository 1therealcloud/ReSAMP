.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_870010__m18
public loc_66c80c
.text segment byte public use32 'CODE'
CTask_870010__m18:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
je short loc_66c80c
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 018h]
loc_66c80c:
mov al, 1
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
