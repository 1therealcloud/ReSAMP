.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CRestart34OverrideRespawnBasePointForMissionE:byte
extern _ZN8CRestart35bOverrideRespawnBasePointForMissionE:byte
extern unk_a43430:byte
extern unk_a43434:byte
public _ZN8CRestart35SetRespawnPointForDurationOfMissionE7CVector
.text segment byte public use32 'CODE'
_ZN8CRestart35SetRespawnPointForDurationOfMissionE7CVector:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov byte ptr ds:[_ZN8CRestart35bOverrideRespawnBasePointForMissionE], 1
mov dword ptr ds:[_ZN8CRestart34OverrideRespawnBasePointForMissionE], eax
mov dword ptr ds:[unk_a43430], ecx
mov dword ptr ds:[unk_a43434], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
