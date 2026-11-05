.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_a90854:byte
public sub_84a720
public loc_84a730
.text segment byte public use32 'CODE'
sub_84a720:
mov eax, offset unk_a90854
mov ecx, 04Bh
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_84a730:
mov byte ptr [eax - 4], dl
mov dword ptr [eax], edx
add eax, 8
dec ecx
jne short loc_84a730
ret
db 090h,090h,090h,090h
.text ends
end
