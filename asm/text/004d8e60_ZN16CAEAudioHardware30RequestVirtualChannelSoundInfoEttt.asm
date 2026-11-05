.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEAudioHardware30RequestVirtualChannelSoundInfoEttt
public loc_4d8e88
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware30RequestVirtualChannelSoundInfoEttt:
mov ax, word ptr [esp + 4]
cmp ax, 012Ch
jae short loc_4d8e88
mov dx, word ptr [esp + 0Ch]
movzx eax, ax
mov word ptr [ecx + eax*2 + 0430h], dx
mov dx, word ptr [esp + 8]
mov word ptr [ecx + eax*2 + 0688h], dx
loc_4d8e88:
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
