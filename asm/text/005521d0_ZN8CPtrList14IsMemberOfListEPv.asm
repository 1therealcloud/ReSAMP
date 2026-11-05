.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CPtrList14IsMemberOfListEPv
public loc_5521e0
public loc_5521eb
public loc_5521f0
.text segment byte public use32 'CODE'
_ZN8CPtrList14IsMemberOfListEPv:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_5521eb
mov ecx, dword ptr [esp + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5521e0:
cmp ecx, dword ptr [eax]
je short loc_5521f0
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_5521e0
loc_5521eb:
xor al, al
ret 4
loc_5521f0:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
