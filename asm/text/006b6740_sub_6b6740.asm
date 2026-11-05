.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6b6740
public loc_6b6750
public loc_6b6780
.text segment byte public use32 'CODE'
sub_6b6740:
lea eax, [ecx + 080Ch]
mov edx, 2
jmp short loc_6b6750
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b6750:
mov dword ptr [eax - 0BCh], 0
mov dword ptr [eax], 0
add eax, 4
dec edx
jne short loc_6b6750
lea eax, [ecx + 0730h]
mov ecx, 4
mov edx, 03F800000h
jmp short loc_6b6780
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_6b6780:
mov dword ptr [eax - 020h], edx
mov dword ptr [eax], 0
add eax, 4
dec ecx
jne short loc_6b6780
ret
.text ends
end
