.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_972cd0:byte
public sub_84a040
public loc_84a050
.text segment byte public use32 'CODE'
sub_84a040:
mov eax, offset unk_972cd0
mov ecx, 01388h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_84a050:
mov word ptr [eax], 0FFFFh
add eax, 4
dec ecx
jne short loc_84a050
ret
db 090h,090h,090h,090h
.text ends
end
