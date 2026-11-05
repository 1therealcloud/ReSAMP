.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __ftbuf:near
extern __lock_file:near
extern __stbuf:near
extern __try:near
extern _fwrite_0:near
extern _strlen:near
extern sub_82631f:near
extern unk_888290:byte
public _fputs
.text segment byte public use32 'CODE'
_fputs:
push 014h
push offset unk_888290
call near ptr __try
push dword ptr [ebp + 8]
call near ptr _strlen
mov dword ptr [ebp - 01Ch], eax
mov esi, dword ptr [ebp + 0Ch]
push esi
call near ptr __lock_file
pop ecx
pop ecx
and dword ptr [ebp - 4], 0
push esi
call near ptr __stbuf
mov dword ptr [ebp - 020h], eax
push esi
push dword ptr [ebp - 01Ch]
push 1
push dword ptr [ebp + 8]
call near ptr _fwrite_0
mov dword ptr [ebp - 024h], eax
push esi
push dword ptr [ebp - 020h]
call near ptr __ftbuf
add esp, 01Ch
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82631f
xor eax, eax
mov ecx, dword ptr [ebp - 01Ch]
cmp dword ptr [ebp - 024h], ecx
sete al
dec eax
call near ptr __SEH_epilog
ret
.text ends
end
