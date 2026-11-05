.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9788d6:byte
extern unk_9788da:byte
public sub_455680
public loc_4556b2
.text segment byte public use32 'CODE'
sub_455680:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_4556b2
mov eax, ecx
and eax, 0FFFFh
mov edx, eax
shl edx, 5
shr ecx, 010h
cmp cx, word ptr [edx + unk_9788da]
jne short loc_4556b2
cmp eax, -1
je short loc_4556b2
mov ax, word ptr [esp + 8]
mov word ptr [edx + unk_9788d6], ax
loc_4556b2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
