.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __fseek_lk:near
extern __lock_file:near
extern __try:near
extern sub_82378e:near
extern unk_887f70:byte
public _fseek
.text segment byte public use32 'CODE'
_fseek:
push 0Ch
push offset unk_887f70
call near ptr __try
push dword ptr [ebp + 8]
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr __fseek_lk
add esp, 0Ch
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82378e
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
