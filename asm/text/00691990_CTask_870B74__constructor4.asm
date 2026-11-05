.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern __vt__CTask_870B74:byte
extern unk_870a68:byte
public CTask_870B74__constructor4
.text segment byte public use32 'CODE'
CTask_870B74__constructor4:
push esi
push 0
push 0
push 0BFh
push 1
push 6
push 0
push 0
mov esi, ecx
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
mov eax, dword ptr ds:[unk_870a68]
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi], offset __vt__CTask_870B74
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
