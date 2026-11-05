.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gSpeechContextLookup:byte
extern unk_8c6a74:byte
public _ZN23CAEPedSpeechAudioEntity13GetRepeatTimeEs
public loc_4e4800
public loc_4e4819
public loc_4e4833
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity13GetRepeatTimeEs:
mov dx, word ptr [esp + 4]
test dx, dx
jl short loc_4e4833
cmp dx, 0168h
jge short loc_4e4833
mov eax, dword ptr ds:[gSpeechContextLookup]
xor ecx, ecx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_4e4819
mov edi, edi
loc_4e4800:
cmp ax, dx
je short loc_4e4819
inc ecx
movsx eax, cx
shl eax, 4
mov ax, word ptr [eax + gSpeechContextLookup]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4e4800
loc_4e4819:
movsx eax, cx
shl eax, 4
cmp word ptr [eax + gSpeechContextLookup], -1
je short loc_4e4833
mov ax, word ptr [eax + unk_8c6a74]
ret 4
loc_4e4833:
xor ax, ax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
