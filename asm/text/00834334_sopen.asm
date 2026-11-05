.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern __tsopen_lk:near
extern sub_834379:near
extern unk_88dda8:byte
public __sopen
.text segment byte public use32 'CODE'
__sopen:
push 014h
push offset unk_88dda8
call near ptr __try
and dword ptr [ebp - 01Ch], 0
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 014h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 01Ch]
push eax
mov ecx, dword ptr [ebp + 010h]
call near ptr __tsopen_lk
add esp, 014h
mov dword ptr [ebp - 024h], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_834379
mov eax, dword ptr [ebp - 024h]
call near ptr __SEH_epilog
ret
.text ends
end
