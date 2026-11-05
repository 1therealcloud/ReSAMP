.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gGlobalSpeechContextNextPlayTime:byte
extern gSpeechContextLookup:byte
extern unk_8c6a74:byte
public CPedSound__SetDelayForNextAudio
public loc_4e4a50
public loc_4e4a69
public loc_4e4abd
public loc_4e4ad2
public loc_4e4ad3
.text segment byte public use32 'CODE'
CPedSound__SetDelayForNextAudio:
push ebx
push edi
mov edi, dword ptr [esp + 0Ch]
test di, di
mov ebx, ecx
jl near ptr loc_4e4ad3
cmp di, 0168h
jge near ptr loc_4e4ad3
mov eax, dword ptr ds:[gSpeechContextLookup]
xor ecx, ecx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_4e4a69
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e4a50:
cmp ax, di
je short loc_4e4a69
inc ecx
movsx eax, cx
shl eax, 4
mov ax, word ptr [eax + gSpeechContextLookup]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4e4a50
loc_4e4a69:
push esi
movsx esi, cx
shl esi, 4
cmp word ptr [esi + gSpeechContextLookup], -1
je short loc_4e4ad2
push 03E8h
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add ax, word ptr [esi + unk_8c6a74]
add esp, 8
cmp di, 0153h
jle short loc_4e4abd
cmp di, 0167h
jge short loc_4e4abd
movsx ecx, ax
add ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edi, 0FFFFFEACh
movsx edx, di
pop esi
pop edi
mov dword ptr [ebx + edx*4 + 0B4h], ecx
pop ebx
ret 4
loc_4e4abd:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
movsx eax, ax
add eax, ecx
movsx ecx, di
mov dword ptr [ecx*4 + gGlobalSpeechContextNextPlayTime], eax
loc_4e4ad2:
pop esi
loc_4e4ad3:
pop edi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
