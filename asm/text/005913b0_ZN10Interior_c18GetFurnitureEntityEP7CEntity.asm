.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10Interior_c18GetFurnitureEntityEP7CEntity
public loc_5913c0
public loc_5913cc
public loc_5913ce
.text segment byte public use32 'CODE'
_ZN10Interior_c18GetFurnitureEntityEP7CEntity:
mov eax, dword ptr [ecx + 05Ch]
test eax, eax
je short loc_5913cc
mov ecx, dword ptr [esp + 4]
jmp short loc_5913c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5913c0:
cmp dword ptr [eax + 8], ecx
je short loc_5913ce
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_5913c0
loc_5913cc:
xor eax, eax
loc_5913ce:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
