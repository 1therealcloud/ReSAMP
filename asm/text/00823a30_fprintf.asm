.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __ftbuf:near
extern __lock_file:near
extern __output:near
extern __stbuf:near
extern __try:near
extern sub_823a84:near
extern unk_887fd8:byte
public _fprintf
.text segment byte public use32 'CODE'
_fprintf:
push 014h
push offset unk_887fd8
call near ptr __try
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 01Ch], esi
push esi
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
push esi
call near ptr __stbuf
mov dword ptr [ebp - 020h], eax
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 0Ch]
push esi
call near ptr __output
mov dword ptr [ebp - 024h], eax
push esi
push dword ptr [ebp - 020h]
call near ptr __ftbuf
add esp, 018h
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_823a84
mov eax, dword ptr [ebp - 024h]
call near ptr __SEH_epilog
ret
.text ends
end
