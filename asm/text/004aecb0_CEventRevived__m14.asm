.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public CEventRevived__m14
public loc_4aecc2
.text segment byte public use32 'CODE'
CEventRevived__m14:
mov ecx, dword ptr [esp + 4]
cmp byte ptr [ecx + 0484h], 2
jne short loc_4aecc2
xor al, al
ret 4
loc_4aecc2:
call near ptr _ZNK4CPed7IsAliveEv
neg al
sbb eax, eax
inc eax
ret 4
db 090h
.text ends
end
