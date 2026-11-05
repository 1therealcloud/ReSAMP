.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_130:near
extern unk_c03970:byte
extern unk_c03974:byte
extern unk_c03978:byte
extern unk_c0397c:byte
public sub_8508c0
.text segment byte public use32 'CODE'
sub_8508c0:
xor eax, eax
mov dword ptr ds:[unk_c03970], eax
mov dword ptr ds:[unk_c03974], eax
mov dword ptr ds:[unk_c03978], eax
push offset nullsub_130
mov dword ptr ds:[unk_c0397c], eax
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
