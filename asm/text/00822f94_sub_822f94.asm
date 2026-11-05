.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __lock:near
extern __unlock:near
extern _free:near
extern unk_887ec4:byte
public sub_822f94
public loc_822fb3
.text segment byte public use32 'CODE'
sub_822f94:
push esi
mov esi, ecx
push 0Eh
mov dword ptr [esi], offset unk_887ec4
call near ptr __lock
mov esi, dword ptr [esi + 4]
test esi, esi
pop ecx
je short loc_822fb3
push esi
call near ptr _free
pop ecx
loc_822fb3:
push 0Eh
call near ptr __unlock
pop ecx
pop esi
ret
.text ends
end
