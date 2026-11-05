.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4633E0
public loc_4633f1
.text segment byte public use32 'CODE'
dummy_4633E0:
mov eax, dword ptr [ecx + 01Ch]
test al, 4
jne short loc_4633f1
test eax, 040000h
jne short loc_4633f1
xor eax, eax
ret
loc_4633f1:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
