.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity24ProcessMissionAudioEventEtR7CVectorP9CPhysicalff:near
public CAudioManager__playEventAudioAtEntity
.text segment byte public use32 'CODE'
CAudioManager__playEventAudioAtEntity:
sub esp, 0Ch
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 018h]
push edx
push eax
mov eax, dword ptr [esp + 01Ch]
lea edx, [esp + 0Ch]
push edx
push eax
mov dword ptr [esp + 014h], 0C47A0000h
mov dword ptr [esp + 018h], 0C47A0000h
mov dword ptr [esp + 01Ch], 0C47A0000h
call near ptr _ZN20CAEScriptAudioEntity24ProcessMissionAudioEventEtR7CVectorP9CPhysicalff
add esp, 0Ch
ret 010h
db 090h
.text ends
end
