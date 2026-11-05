.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gGlobalSpeechContextNextPlayTime:byte
public _ZN23CAEPedSpeechAudioEntity28CanWePlayGlobalSpeechContextEs
public loc_4e4a0d
public loc_4e4a1a
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity28CanWePlayGlobalSpeechContextEs:
mov eax, dword ptr [esp + 4]
test ax, ax
jl short loc_4e4a1a
cmp ax, 0168h
jge short loc_4e4a1a
cmp ax, 0153h
jle short loc_4e4a0d
cmp ax, 0167h
jge short loc_4e4a0d
add eax, 0FFFFFEACh
movsx eax, ax
mov eax, dword ptr [ecx + eax*4 + 0B4h]
ret 4
loc_4e4a0d:
movsx ecx, ax
mov eax, dword ptr [ecx*4 + gGlobalSpeechContextNextPlayTime]
ret 4
loc_4e4a1a:
xor eax, eax
ret 4
db 090h
.text ends
end
