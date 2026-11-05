.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public _sub_4AD800
public loc_4ad822
public loc_4ad828
.text segment byte public use32 'CODE'
_sub_4AD800:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4ad822
mov eax, dword ptr [esi + 0Ch]
cmp eax, 4
je short loc_4ad828
cmp eax, 8
je short loc_4ad828
cmp eax, 9
je short loc_4ad828
loc_4ad822:
xor al, al
pop esi
ret 4
loc_4ad828:
mov al, 1
pop esi
ret 4
db 090h,090h
.text ends
end
