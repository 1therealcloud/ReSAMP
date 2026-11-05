.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4E7920
public loc_4e792e
.text segment byte public use32 'CODE'
dummy_4E7920:
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_4e792e
mov eax, dword ptr [ecx + 0B8h]
ret
loc_4e792e:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
