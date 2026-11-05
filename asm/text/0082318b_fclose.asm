.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __fclose_lk:near
extern __lock_file:near
extern __try:near
extern sub_8231d4:near
extern unk_887ec8:byte
public _fclose
public loc_8231a8
public loc_8231b1
.text segment byte public use32 'CODE'
_fclose:
push 0Ch
push offset unk_887ec8
call near ptr __try
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
mov esi, dword ptr [ebp + 8]
test byte ptr [esi + 0Ch], 040h
je short loc_8231b1
and dword ptr [esi + 0Ch], 0
loc_8231a8:
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
loc_8231b1:
push esi
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
push esi
call near ptr __fclose_lk
pop ecx
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8231d4
jmp short loc_8231a8
mov esi, dword ptr [ebp + 8]
.text ends
end
