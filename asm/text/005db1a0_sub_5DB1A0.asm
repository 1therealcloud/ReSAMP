.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPPTriPlantBuffer5FlushEv:near
public _sub_5DB1A0
public loc_5db1c0
.text segment byte public use32 'CODE'
_sub_5DB1A0:
mov eax, dword ptr [ecx + 0B84h]
cmp eax, dword ptr [esp + 4]
jne short loc_5db1c0
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 8]
add eax, edx
cmp eax, 020h
mov dword ptr [ecx], eax
jl short loc_5db1c0
call near ptr _ZN17CPPTriPlantBuffer5FlushEv
loc_5db1c0:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
