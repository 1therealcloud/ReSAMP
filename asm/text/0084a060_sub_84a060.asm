.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_977af0:byte
public sub_84a060
public loc_84a070
.text segment byte public use32 'CODE'
sub_84a060:
mov eax, offset unk_977af0
mov ecx, 020h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_84a070:
mov word ptr [eax], 0FFFFh
add eax, 4
dec ecx
jne short loc_84a070
ret
db 090h,090h,090h,090h
.text ends
end
