.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern unk_86f120:byte
extern unk_86f128:byte
public _sub_653AA0
public loc_653ab8
public loc_653abe
public loc_653ace
.text segment byte public use32 'CODE'
_sub_653AA0:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_653ab8
fld dword ptr ds:[unk_86f128]
jmp short loc_653abe
loc_653ab8:
fld dword ptr ds:[unk_86f120]
loc_653abe:
fcomp dword ptr [esi + 010h]
pop esi
fnstsw ax
test ah, 5
jp short loc_653ace
mov al, 1
ret 4
loc_653ace:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
