.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?trainGetCarriageCount@CTrain@@QAEI@Z
public loc_6f5ce0
public loc_6f5ceb
.text segment byte public use32 'CODE'
?trainGetCarriageCount@CTrain@@QAEI@Z:
mov ecx, dword ptr [ecx + 05D4h]
xor eax, eax
test ecx, ecx
je short loc_6f5ceb
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f5ce0:
mov ecx, dword ptr [ecx + 05D4h]
inc eax
test ecx, ecx
jne short loc_6f5ce0
loc_6f5ceb:
ret
db 090h,090h,090h,090h
.text ends
end
