.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_977bc4:byte
public _ZN10CPhoneInfo23HasMessageBeenDisplayedEi
public loc_4541b3
public loc_4541b8
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo23HasMessageBeenDisplayedEi:
mov al, byte ptr ds:[unk_977bc4]
test al, al
jne short loc_4541b8
mov eax, dword ptr [esp + 4]
inc eax
imul eax, eax, 034h
mov eax, dword ptr [eax + ecx*1]
cmp eax, 6
je short loc_4541b3
cmp eax, 7
je short loc_4541b3
cmp eax, 8
jne short loc_4541b8
loc_4541b3:
mov al, 1
ret 4
loc_4541b8:
xor al, al
ret 4
db 090h,090h,090h
.text ends
end
