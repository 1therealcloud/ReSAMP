.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_977b7c:byte
public sub_84a080
public loc_84a090
.text segment byte public use32 'CODE'
sub_84a080:
mov eax, offset unk_977b7c
mov ecx, 8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_84a090:
mov word ptr [eax], 0FFFFh
add eax, 4
dec ecx
jne short loc_84a090
ret
db 090h,090h,090h,090h
.text ends
end
