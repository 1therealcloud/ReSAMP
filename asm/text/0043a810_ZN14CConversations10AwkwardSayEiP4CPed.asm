.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine19PreloadMissionAudioEhi:near
extern _ZN12CAudioEngine23AttachMissionAudioToPedEhP4CPed:near
extern _ZN14CConversations18m_AwkwardSayStatusE:byte
public _ZN14CConversations10AwkwardSayEiP4CPed
.text segment byte public use32 'CODE'
_ZN14CConversations10AwkwardSayEiP4CPed:
mov eax, dword ptr [esp + 4]
push eax
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19PreloadMissionAudioEhi
mov ecx, dword ptr [esp + 8]
push ecx
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine23AttachMissionAudioToPedEhP4CPed
mov dword ptr ds:[_ZN14CConversations18m_AwkwardSayStatusE], 1
ret
db 090h,090h,090h
.text ends
end
