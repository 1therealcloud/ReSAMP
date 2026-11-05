.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAudioManager__playEventAudioAtEntity:near
public CAudio__ReportMissionAudioEvent_Vehicle
.text segment byte public use32 'CODE'
CAudio__ReportMissionAudioEvent_Vehicle:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push 03F800000h
push 0
push eax
push edx
add ecx, 02A0h
call near ptr CAudioManager__playEventAudioAtEntity
ret 8
db 090h
.text ends
end
