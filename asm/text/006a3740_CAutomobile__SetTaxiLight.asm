.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAutomobile__SetTaxiLight
.text segment byte public use32 'CODE'
CAutomobile__SetTaxiLight:
mov al, byte ptr [ecx + 0868h]
xor al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 0868h]
and al, 1
xor dl, al
mov byte ptr [ecx + 0868h], dl
ret 4
db 090h,090h,090h
.text ends
end
