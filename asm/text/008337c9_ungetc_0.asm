.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __lock_file:near
extern __try:near
extern _ungetc:near
extern sub_833804:near
extern unk_88db90:byte
public _ungetc_0
.text segment byte public use32 'CODE'
_ungetc_0:
push 0Ch
push offset unk_88db90
call near ptr __try
push dword ptr [ebp + 0Ch]
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr _ungetc
pop ecx
pop ecx
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_833804
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
