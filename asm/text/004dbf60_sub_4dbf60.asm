.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
public sub_4dbf60
public loc_4dbf82
public loc_4dbf8a
.text segment byte public use32 'CODE'
sub_4dbf60:
push ecx
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4dbf82
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4dbf82
mov al, byte ptr [ecx + 1]
test al, al
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
je short loc_4dbf8a
loc_4dbf82:
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
loc_4dbf8a:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
movsx ecx, word ptr [ecx + 4]
push eax
push 0
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
