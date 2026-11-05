.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __lockexit:near
extern __onexit_lk:near
extern __try:near
extern sub_821d18:near
extern unk_887e20:byte
public __onexit
.text segment byte public use32 'CODE'
__onexit:
push 0Ch
push offset unk_887e20
call near ptr __try
call near ptr __lockexit
and dword ptr [ebp - 4], 0
mov edi, dword ptr [ebp + 8]
call near ptr __onexit_lk
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_821d18
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
