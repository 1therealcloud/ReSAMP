.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CAEBankLoader13GetBankLookupEt
public loc_4e01c4
public loc_4e01c9
.text segment byte public use32 'CODE'
_ZN13CAEBankLoader13GetBankLookupEt:
mov al, byte ptr [ecx + 014h]
test al, al
je short loc_4e01c4
movzx eax, word ptr [esp + 4]
movsx edx, word ptr [ecx + 0Eh]
cmp eax, edx
jl short loc_4e01c9
loc_4e01c4:
xor eax, eax
ret 4
loc_4e01c9:
mov ecx, dword ptr [ecx + 4]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
