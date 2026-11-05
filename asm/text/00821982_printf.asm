.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __ftbuf:near
extern __lock_file2:near
extern __output:near
extern __stbuf:near
extern __try:near
extern sub_8219dd:near
extern unk_887dc0:byte
extern unk_8e2c50:byte
public _printf
.text segment byte public use32 'CODE'
_printf:
push 010h
push offset unk_887dc0
call near ptr __try
mov esi, offset unk_8e2c50
push esi
push 1
call near ptr __lock_file2
pop ecx
pop ecx
and dword ptr [ebp - 4], 0
push esi
call near ptr __stbuf
mov dword ptr [ebp - 01Ch], eax
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp + 8]
push esi
call near ptr __output
mov dword ptr [ebp - 020h], eax
push esi
push dword ptr [ebp - 01Ch]
call near ptr __ftbuf
add esp, 018h
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8219dd
mov eax, dword ptr [ebp - 020h]
call near ptr __SEH_epilog
ret
.text ends
end
