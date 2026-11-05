.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMissionCleanup15AddEntityToListEih
public loc_4637e4
public loc_4637f6
.text segment byte public use32 'CODE'
_ZN15CMissionCleanup15AddEntityToListEih:
xor edx, edx
mov eax, ecx
loc_4637e4:
cmp byte ptr [eax], 0
je short loc_4637f6
add eax, 8
inc edx
cmp dx, 04Bh
jb short loc_4637e4
ret 8
loc_4637f6:
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov dl, byte ptr [esp + 8]
mov byte ptr [eax], dl
inc byte ptr [ecx + 0258h]
ret 8
db 090h,090h,090h,090h
.text ends
end
