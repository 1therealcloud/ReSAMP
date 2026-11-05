.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN11CAutomobile14SetPanelDamageE7ePanelsb:near
extern _ZN11CAutomobile15SetBumperDamageE7ePanelsb:near
public _ZN11CAutomobile20SetupDamageAfterLoadEv
public loc_6b3ea6
public loc_6b3ebb
public loc_6b3ed0
public loc_6b3ee5
public loc_6b3efa
public loc_6b3f0f
public loc_6b3f24
public loc_6b3f39
public loc_6b3f4e
public loc_6b3f63
.text segment byte public use32 'CODE'
_ZN11CAutomobile20SetupDamageAfterLoadEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0678h]
test eax, eax
je short loc_6b3ea6
push 0
push 5
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
loc_6b3ea6:
mov eax, dword ptr [esi + 0688h]
test eax, eax
je short loc_6b3ebb
push 0
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6b3ebb:
mov eax, dword ptr [esi + 067Ch]
test eax, eax
je short loc_6b3ed0
push 0
push 6
mov ecx, esi
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
loc_6b3ed0:
mov eax, dword ptr [esi + 068Ch]
test eax, eax
je short loc_6b3ee5
push 0
push 1
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6b3ee5:
mov eax, dword ptr [esi + 0670h]
test eax, eax
je short loc_6b3efa
push 0
push 2
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6b3efa:
mov eax, dword ptr [esi + 0668h]
test eax, eax
je short loc_6b3f0f
push 0
push 3
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6b3f0f:
mov eax, dword ptr [esi + 0674h]
test eax, eax
je short loc_6b3f24
push 0
push 4
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6b3f24:
mov eax, dword ptr [esi + 066Ch]
test eax, eax
je short loc_6b3f39
push 0
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_6b3f39:
mov eax, dword ptr [esi + 0684h]
test eax, eax
je short loc_6b3f4e
push 0
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_6b3f4e:
mov eax, dword ptr [esi + 0680h]
test eax, eax
je short loc_6b3f63
push 0
push 1
mov ecx, esi
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_6b3f63:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
