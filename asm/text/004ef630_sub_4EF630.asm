.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4EF630
public loc_4ef652
.text segment byte public use32 'CODE'
_sub_4EF630:
mov ax, word ptr [esp + 4]
sub ax, word ptr [ecx + 2]
js short loc_4ef652
movzx edx, word ptr [ecx]
movsx eax, ax
cmp eax, edx
jge short loc_4ef652
mov ecx, dword ptr [ecx + 087F4h]
mov ax, word ptr [ecx + eax*2]
ret 4
loc_4ef652:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
