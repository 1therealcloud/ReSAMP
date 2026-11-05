.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __lock:near
extern __try:near
extern sub_836da3:near
extern sub_836ece:near
extern unk_88df18:byte
public _getcwd
.text segment byte public use32 'CODE'
_getcwd:
push 0Ch
push offset unk_88df18
call near ptr __try
push 7
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
push 0
call near ptr sub_836da3
add esp, 0Ch
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_836ece
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
