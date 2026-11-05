.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEAudioHardware15SetChannelFlagsEsts
public loc_4d952b
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware15SetChannelFlagsEsts:
mov ax, word ptr [esp + 4]
test ax, ax
jl short loc_4d952b
mov dx, word ptr [esp + 8]
movsx eax, ax
cmp dx, word ptr [ecx + eax*2 + 090h]
jae short loc_4d952b
movzx edx, dx
add edx, eax
mov ax, word ptr [esp + 0Ch]
mov word ptr [ecx + edx*2 + 6], ax
loc_4d952b:
ret 0Ch
db 090h,090h
.text ends
end
