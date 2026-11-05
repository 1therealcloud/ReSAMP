.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic11SkipVehicleE:byte
extern _ZN10CGameLogic15SkipDestinationE:byte
extern _ZN10CGameLogic24SkipToBeFinishedByScriptE:byte
extern _ZN10CGameLogic26SkipDestinationOrientationE:byte
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN10CGameLogic9SkipTimerE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_96a8d8:byte
extern unk_96a8dc:byte
public _ZN10CGameLogic9SetUpSkipE7CVectorfbP8CVehicleb
public loc_4423ea
public loc_44246b
.text segment byte public use32 'CODE'
_ZN10CGameLogic9SetUpSkipE7CVectorfbP8CVehicleb:
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 2
jne short loc_4423ea
push 0
push 0
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 1
push 03F000000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
loc_4423ea:
push 0
mov dword ptr ds:[_ZN10CGameLogic9SkipStateE], 0
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Fh], 0FEh
mov al, byte ptr [esp + 018h]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
add esp, 4
neg al
mov dword ptr ds:[_ZN10CGameLogic15SkipDestinationE], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr ds:[_ZN10CGameLogic26SkipDestinationOrientationE], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_96a8d8], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sbb eax, eax
and eax, 3
inc eax
test ecx, ecx
mov dword ptr ds:[_ZN10CGameLogic9SkipStateE], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr ds:[unk_96a8dc], eax
mov dword ptr ds:[_ZN10CGameLogic9SkipTimerE], edx
mov dword ptr ds:[_ZN10CGameLogic11SkipVehicleE], ecx
je short loc_44246b
push offset _ZN10CGameLogic11SkipVehicleE
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esp + 01Ch]
mov byte ptr ds:[_ZN10CGameLogic24SkipToBeFinishedByScriptE], al
ret
loc_44246b:
mov cl, byte ptr [esp + 01Ch]
mov byte ptr ds:[_ZN10CGameLogic24SkipToBeFinishedByScriptE], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
