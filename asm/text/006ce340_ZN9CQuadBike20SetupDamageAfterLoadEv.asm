.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN11CAutomobile15SetBumperDamageE7ePanelsb:near
public _ZN9CQuadBike20SetupDamageAfterLoadEv
public loc_6ce356
public loc_6ce36b
.text segment byte public use32 'CODE'
_ZN9CQuadBike20SetupDamageAfterLoadEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0678h]
test eax, eax
je short loc_6ce356
push 0
push 5
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
loc_6ce356:
mov eax, dword ptr [esi + 067Ch]
test eax, eax
je short loc_6ce36b
push 0
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6ce36b:
pop esi
ret
db 090h,090h,090h
.text ends
end
