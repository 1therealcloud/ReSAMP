.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __lock:near
extern __try:near
extern _getenv:near
extern sub_8240fd:near
extern unk_888028:byte
public sub_8240c7
.text segment byte public use32 'CODE'
sub_8240c7:
push 0Ch
push offset unk_888028
call near ptr __try
push 7
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 8]
call near ptr _getenv
pop ecx
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8240fd
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
