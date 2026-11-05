.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0b1f4:byte
extern unk_c0bbf4:byte
public sub_608750
public loc_608760
public loc_608772
.text segment byte public use32 'CODE'
sub_608750:
mov ecx, dword ptr [esp + 4]
xor dl, dl
mov eax, offset unk_c0b1f4
jmp short loc_608760
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_608760:
cmp dword ptr [eax], ecx
je short loc_608772
add eax, 014h
cmp eax, offset unk_c0bbf4
jl short loc_608760
movzx eax, dl
ret
loc_608772:
mov al, 1
movzx eax, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
