.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public dummy_4B27B0
public loc_4b27c9
.text segment byte public use32 'CODE'
dummy_4B27B0:
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_4b27c9
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b27c9
mov al, 1
ret
loc_4b27c9:
xor al, al
ret
db 090h,090h,090h,090h
.text ends
end
