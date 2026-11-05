.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_588800
public loc_588814
.text segment byte public use32 'CODE'
_sub_588800:
mov eax, dword ptr [esp + 4]
cmp eax, 0Ah
jl short loc_588814
cmp eax, 010h
jge short loc_588814
mov eax, 1
ret
loc_588814:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
