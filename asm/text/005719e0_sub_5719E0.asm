.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5719E0
public loc_5719f0
public loc_5719f7
.text segment byte public use32 'CODE'
_sub_5719E0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
je short loc_5719f7
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5719f0:
mov ecx, dword ptr [ecx]
inc eax
test ecx, ecx
jne short loc_5719f0
loc_5719f7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
