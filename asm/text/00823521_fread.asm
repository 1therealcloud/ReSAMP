.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __lock_file:near
extern __try:near
extern _fread_0:near
extern sub_823563:near
extern unk_887f50:byte
public _fread
.text segment byte public use32 'CODE'
_fread:
push 0Ch
push offset unk_887f50
call near ptr __try
push dword ptr [ebp + 014h]
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr _fread_0
add esp, 010h
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_823563
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
