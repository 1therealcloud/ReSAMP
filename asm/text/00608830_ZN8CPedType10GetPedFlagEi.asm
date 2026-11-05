.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CPedType10GetPedFlagEi
public loc_608841
.text segment byte public use32 'CODE'
_ZN8CPedType10GetPedFlagEi:
mov ecx, dword ptr [esp + 4]
cmp ecx, 020h
jge short loc_608841
mov eax, 1
shl eax, cl
ret
loc_608841:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
