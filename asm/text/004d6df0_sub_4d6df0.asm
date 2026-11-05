.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern unk_ba6831:byte
public sub_4d6df0
public loc_4d6e19
public loc_4d6e21
.text segment byte public use32 'CODE'
sub_4d6df0:
push ecx
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
push esi
push edi
mov esi, ecx
jne short loc_4d6e19
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4d6e19
mov al, byte ptr ds:[unk_ba6831]
test al, al
jne short loc_4d6e19
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esp + 8], eax
jmp short loc_4d6e21
loc_4d6e19:
mov dword ptr [esp + 8], 0
loc_4d6e21:
mov edi, dword ptr [esp + 8]
xor ecx, ecx
mov cx, word ptr [esi + 4]
push edi
push 0
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf
xor edx, edx
mov dx, word ptr [esi + 4]
push edi
push 0
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
