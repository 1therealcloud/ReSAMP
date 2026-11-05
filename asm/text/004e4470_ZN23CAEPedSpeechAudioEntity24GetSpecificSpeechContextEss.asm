.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gSpeechContextLookup:byte
extern unk_8c6a6a:byte
public _ZN23CAEPedSpeechAudioEntity24GetSpecificSpeechContextEss
public loc_4e44a0
public loc_4e44b9
public loc_4e44dd
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity24GetSpecificSpeechContextEss:
mov dx, word ptr [esp + 4]
test dx, dx
push esi
jl short loc_4e44dd
cmp dx, 0168h
jge short loc_4e44dd
mov si, word ptr [esp + 0Ch]
test si, si
jl short loc_4e44dd
cmp si, 6
jge short loc_4e44dd
mov eax, dword ptr ds:[gSpeechContextLookup]
xor ecx, ecx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_4e44b9
nop
loc_4e44a0:
cmp ax, dx
je short loc_4e44b9
inc ecx
movsx eax, cx
shl eax, 4
mov ax, word ptr [eax + gSpeechContextLookup]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4e44a0
loc_4e44b9:
movsx eax, cx
mov ecx, eax
shl ecx, 4
cmp word ptr [ecx + gSpeechContextLookup], -1
je short loc_4e44dd
movsx edx, si
lea eax, [edx + eax*8]
mov ax, word ptr [eax*2 + unk_8c6a6a]
pop esi
ret 8
loc_4e44dd:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
