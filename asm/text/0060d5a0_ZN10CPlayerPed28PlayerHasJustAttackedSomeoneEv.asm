.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed19PlayerWantsToAttackEv:near
public _ZN10CPlayerPed28PlayerHasJustAttackedSomeoneEv
.text segment byte public use32 'CODE'
_ZN10CPlayerPed28PlayerHasJustAttackedSomeoneEv:
jmp near ptr _ZN10CPlayerPed19PlayerWantsToAttackEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
