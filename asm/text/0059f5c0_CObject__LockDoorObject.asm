.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_59f4b0:near
public CObject__LockDoorObject
.text segment byte public use32 'CODE'
CObject__LockDoorObject:
mov edx, dword ptr [ecx + 040h]
mov eax, dword ptr [ecx + 0140h]
or edx, 0Ch
and eax, 0FFFF7FFFh
mov dword ptr [ecx + 040h], edx
mov dword ptr [ecx + 0140h], eax
jmp near ptr sub_59f4b0
db 090h
.text ends
end
