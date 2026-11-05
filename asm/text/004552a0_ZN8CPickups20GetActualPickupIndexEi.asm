.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9788da:byte
public _ZN8CPickups20GetActualPickupIndexEi
public loc_4552c1
public loc_4552c4
.text segment byte public use32 'CODE'
_ZN8CPickups20GetActualPickupIndexEi:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_4552c1
mov eax, ecx
and eax, 0FFFFh
mov edx, eax
shl edx, 5
shr ecx, 010h
cmp cx, word ptr [edx + unk_9788da]
je short loc_4552c4
loc_4552c1:
or eax, 0FFFFFFFFh
loc_4552c4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
