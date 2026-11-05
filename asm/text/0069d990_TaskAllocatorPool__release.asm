.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _TaskAllocatorPool:byte
public _TaskAllocatorPool__release
public loc_69d9b8
.text segment byte public use32 'CODE'
_TaskAllocatorPool__release:
mov ecx, dword ptr ds:[_TaskAllocatorPool]
mov eax, dword ptr [esp + 4]
push ebx
sub eax, dword ptr [ecx]
mov edx, ecx
mov ecx, dword ptr [ecx + 4]
sar eax, 5
mov bl, byte ptr [ecx + eax*1]
add ecx, eax
or bl, 080h
mov byte ptr [ecx], bl
cmp eax, dword ptr [edx + 0Ch]
pop ebx
jge short loc_69d9b8
mov dword ptr [edx + 0Ch], eax
loc_69d9b8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
