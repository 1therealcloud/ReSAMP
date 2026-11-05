.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5FE9C0
public loc_5fe9d4
.text segment byte public use32 'CODE'
dummy_5FE9C0:
mov eax, dword ptr [esp + 4]
cmp eax, 7
jl short loc_5fe9d4
cmp eax, 010h
jg short loc_5fe9d4
mov eax, 1
ret
loc_5fe9d4:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
