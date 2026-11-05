.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN14CCarFXRenderer10InitialiseEv:near
extern _ZN14CGrassRenderer10InitialiseEv:near
extern _ZN23CCustomBuildingRenderer10InitialiseEv:near
extern _ZN5CText4LoadEh:near
extern _ZN6CTimer10InitialiseEv:near
public _ZN5CGame27InitialiseEssentialsAfterRWEv
public loc_5ba187
public loc_5ba18a
.text segment byte public use32 'CODE'
_ZN5CGame27InitialiseEssentialsAfterRWEv:
push 0
mov ecx, offset TheText
call near ptr _ZN5CText4LoadEh
call near ptr _ZN14CCarFXRenderer10InitialiseEv
test eax, eax
je short loc_5ba187
call near ptr _ZN14CGrassRenderer10InitialiseEv
test al, al
je short loc_5ba187
call near ptr _ZN23CCustomBuildingRenderer10InitialiseEv
test eax, eax
jne short loc_5ba18a
loc_5ba187:
xor al, al
ret
loc_5ba18a:
call near ptr _ZN6CTimer10InitialiseEv
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
