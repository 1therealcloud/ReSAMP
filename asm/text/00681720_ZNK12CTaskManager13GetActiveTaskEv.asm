.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CTaskManager13GetActiveTaskEv
public loc_681722
public loc_681731
.text segment byte public use32 'CODE'
_ZNK12CTaskManager13GetActiveTaskEv:
xor eax, eax
loc_681722:
cmp dword ptr [ecx + eax*4], 0
jne short loc_681731
inc eax
cmp eax, 5
jl short loc_681722
xor eax, eax
ret
loc_681731:
mov eax, dword ptr [ecx + eax*4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
