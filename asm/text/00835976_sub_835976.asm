.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __isindst_lk:near
extern __lock:near
extern __unlock:near
public sub_835976
.text segment byte public use32 'CODE'
sub_835976:
push esi
push 6
call near ptr __lock
mov esi, dword ptr [esp + 0Ch]
call near ptr __isindst_lk
push 6
mov esi, eax
call near ptr __unlock
pop ecx
pop ecx
mov eax, esi
pop esi
ret
.text ends
end
