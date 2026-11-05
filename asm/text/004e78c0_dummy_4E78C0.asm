.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4E78C0
public loc_4e78d2
.text segment byte public use32 'CODE'
dummy_4E78C0:
mov al, byte ptr [ecx + 0Ch]
test al, al
mov eax, 0FFFFFFFFh
je short loc_4e78d2
mov eax, dword ptr [ecx + 0BCh]
loc_4e78d2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
