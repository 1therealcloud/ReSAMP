.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __ftell_lk:near
extern __lock_file:near
extern __try:near
extern sub_826298:near
extern unk_888280:byte
public _ftell
.text segment byte public use32 'CODE'
_ftell:
push 0Ch
push offset unk_888280
call near ptr __try
push dword ptr [ebp + 8]
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 8]
call near ptr __ftell_lk
pop ecx
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_826298
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
