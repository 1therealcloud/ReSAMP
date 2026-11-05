.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEAudioHardware16SetChannelVolumeEstfh
public loc_4d889c
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware16SetChannelVolumeEstfh:
mov ax, word ptr [esp + 4]
test ax, ax
jl short loc_4d889c
mov dx, word ptr [esp + 8]
movsx eax, ax
cmp dx, word ptr [ecx + eax*2 + 090h]
jae short loc_4d889c
fld dword ptr [esp + 0Ch]
movzx edx, dx
add edx, eax
fstp dword ptr [ecx + edx*4 + 0110h]
loc_4d889c:
ret 010h
db 090h
.text ends
end
