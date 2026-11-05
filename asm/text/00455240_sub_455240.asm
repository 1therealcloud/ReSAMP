.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups17aPickUpsCollectedE:byte
extern _ZN8CPickups20CollectedPickUpIndexE:byte
extern unk_9788da:byte
public sub_455240
public loc_45527c
.text segment byte public use32 'CODE'
sub_455240:
mov eax, dword ptr [esp + 4]
mov ecx, eax
shl ecx, 5
movzx edx, word ptr [ecx + unk_9788da]
shl edx, 010h
or edx, eax
mov ax, word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE]
movzx ecx, ax
inc ax
cmp ax, 014h
mov dword ptr [ecx*4 + _ZN8CPickups17aPickUpsCollectedE], edx
mov word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE], ax
jb short loc_45527c
mov word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE], 0
loc_45527c:
ret
db 090h,090h,090h
.text ends
end
