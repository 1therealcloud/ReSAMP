.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern octTreePool:byte
extern unk_bc12e8:byte
extern unk_bc12ec:byte
extern unk_bc12f0:byte
extern unk_bc12f4:byte
public _ZN8COctTree12ShutdownPoolEv
public loc_5a6f9e
public loc_5a6fb6
.text segment byte public use32 'CODE'
_ZN8COctTree12ShutdownPoolEv:
mov eax, dword ptr ds:[unk_bc12ec]
push ebx
xor ebx, ebx
cmp eax, ebx
jle short loc_5a6fb6
cmp byte ptr ds:[unk_bc12f4], bl
je short loc_5a6f9e
mov eax, dword ptr ds:[octTreePool]
push eax
call near ptr _ZdlPv
mov ecx, dword ptr ds:[unk_bc12e8]
push ecx
call near ptr _ZdlPv
add esp, 8
loc_5a6f9e:
mov dword ptr ds:[octTreePool], ebx
mov dword ptr ds:[unk_bc12e8], ebx
mov dword ptr ds:[unk_bc12ec], ebx
mov dword ptr ds:[unk_bc12f0], ebx
loc_5a6fb6:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
