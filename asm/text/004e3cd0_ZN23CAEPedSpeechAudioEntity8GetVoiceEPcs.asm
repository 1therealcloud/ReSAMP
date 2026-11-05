.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PlayerVoiceNames:byte
extern emergencyPedVoiceNames:byte
extern emergencyPedVoiceTables:byte
extern gGfdSpeechVoiceToBankLookup:byte
extern gGngSpeechVoiceToBankLookup:byte
extern gPlySpeechVoiceToBankLookup:byte
extern gangVoiceNames:byte
extern pedVoiceNames:byte
extern pedVoiceNamesEnd:byte
extern specialPedsVoiceNames:byte
public _ZN23CAEPedSpeechAudioEntity8GetVoiceEPcs
public loc_4e3ce9
public loc_4e3cf4
public loc_4e3cf8
public loc_4e3d18
public loc_4e3d1c
public loc_4e3d21
public loc_4e3d3a
public loc_4e3d42
public loc_4e3d50
public loc_4e3d54
public loc_4e3d74
public loc_4e3d78
public loc_4e3d7d
public loc_4e3d96
public loc_4e3da1
public loc_4e3da5
public loc_4e3dc5
public loc_4e3dc9
public loc_4e3dce
public loc_4e3deb
public loc_4e3df6
public loc_4e3e00
public loc_4e3e20
public loc_4e3e24
public loc_4e3e29
public loc_4e3e46
public loc_4e3e51
public loc_4e3e55
public loc_4e3e75
public loc_4e3e79
public loc_4e3e7e
public loc_4e3e92
public loc_4e3e9c
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity8GetVoiceEPcs:
movsx eax, word ptr [esp + 8]
cmp eax, 4
push ebx
push ebp
push esi
push edi
db 0Fh,087h,0B0h,01h,00h,00h ; ja 0x4e3e92
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e3e9c]
dd offset loc_4e3e9c
loc_4e3ce9:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
mov edi, offset pedVoiceNames
loc_4e3cf4:
mov esi, edi
mov ecx, eax
loc_4e3cf8:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_4e3d1c
test dl, dl
je short loc_4e3d18
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_4e3d1c
add ecx, 2
add esi, 2
test dl, dl
jne short loc_4e3cf8
loc_4e3d18:
xor ecx, ecx
jmp short loc_4e3d21
loc_4e3d1c:
sbb ecx, ecx
sbb ecx, -1
loc_4e3d21:
test ecx, ecx
je short loc_4e3d3a
add edi, 014h
inc ebp
cmp edi, offset pedVoiceNamesEnd
jl short loc_4e3cf4
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
ret
loc_4e3d3a:
pop edi
pop esi
mov ax, bp
pop ebp
pop ebx
ret
loc_4e3d42:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
mov edi, offset emergencyPedVoiceNames
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e3d50:
mov esi, edi
mov ecx, eax
loc_4e3d54:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_4e3d78
test dl, dl
je short loc_4e3d74
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_4e3d78
add ecx, 2
add esi, 2
test dl, dl
jne short loc_4e3d54
loc_4e3d74:
xor ecx, ecx
jmp short loc_4e3d7d
loc_4e3d78:
sbb ecx, ecx
sbb ecx, -1
loc_4e3d7d:
test ecx, ecx
je short loc_4e3d3a
add edi, 014h
inc ebp
cmp edi, offset emergencyPedVoiceTables
jl short loc_4e3d50
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
ret
loc_4e3d96:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
mov edi, offset PlayerVoiceNames
loc_4e3da1:
mov esi, edi
mov ecx, eax
loc_4e3da5:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_4e3dc9
test dl, dl
je short loc_4e3dc5
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_4e3dc9
add ecx, 2
add esi, 2
test dl, dl
jne short loc_4e3da5
loc_4e3dc5:
xor ecx, ecx
jmp short loc_4e3dce
loc_4e3dc9:
sbb ecx, ecx
sbb ecx, -1
loc_4e3dce:
test ecx, ecx
je near ptr loc_4e3d3a
add edi, 014h
inc ebp
cmp edi, offset gPlySpeechVoiceToBankLookup
jl short loc_4e3da1
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
ret
loc_4e3deb:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
mov edi, offset gangVoiceNames
loc_4e3df6:
mov esi, edi
mov ecx, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4e3e00:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_4e3e24
test dl, dl
je short loc_4e3e20
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_4e3e24
add ecx, 2
add esi, 2
test dl, dl
jne short loc_4e3e00
loc_4e3e20:
xor ecx, ecx
jmp short loc_4e3e29
loc_4e3e24:
sbb ecx, ecx
sbb ecx, -1
loc_4e3e29:
test ecx, ecx
je near ptr loc_4e3d3a
add edi, 014h
inc ebp
cmp edi, offset gGngSpeechVoiceToBankLookup
jl short loc_4e3df6
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
ret
loc_4e3e46:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
mov edi, offset specialPedsVoiceNames
loc_4e3e51:
mov esi, edi
mov ecx, eax
loc_4e3e55:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_4e3e79
test dl, dl
je short loc_4e3e75
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_4e3e79
add ecx, 2
add esi, 2
test dl, dl
jne short loc_4e3e55
loc_4e3e75:
xor ecx, ecx
jmp short loc_4e3e7e
loc_4e3e79:
sbb ecx, ecx
sbb ecx, -1
loc_4e3e7e:
test ecx, ecx
je near ptr loc_4e3d3a
add edi, 014h
inc ebp
cmp edi, offset gGfdSpeechVoiceToBankLookup
jl short loc_4e3e51
loc_4e3e92:
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
ret
nop
loc_4e3e9c:
dd offset loc_4e3ce9
dd offset loc_4e3d42
dd offset loc_4e3d96
dd offset loc_4e3deb
dd offset loc_4e3e46
.text ends
end
