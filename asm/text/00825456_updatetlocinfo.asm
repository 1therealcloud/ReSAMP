.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __lock:near
extern __try:near
extern sub_82524d:near
extern sub_825488:near
extern unk_888258:byte
public ___updatetlocinfo
.text segment byte public use32 'CODE'
___updatetlocinfo:
push 0Ch
push offset unk_888258
call near ptr __try
push 0Ch
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
call near ptr sub_82524d
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_825488
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
