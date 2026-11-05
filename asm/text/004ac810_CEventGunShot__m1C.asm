.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public CEventGunShot__m1C
public loc_4ac82c
.text segment byte public use32 'CODE'
CEventGunShot__m1C:
mov ecx, dword ptr [ecx + 014h]
test ecx, ecx
je short loc_4ac82c
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_4ac82c
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4ac82c
mov al, 1
ret
loc_4ac82c:
xor al, al
ret
db 090h
.text ends
end
