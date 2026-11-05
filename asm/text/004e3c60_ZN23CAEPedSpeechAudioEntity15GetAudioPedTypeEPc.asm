.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _voiceTypes:byte
public _ZN23CAEPedSpeechAudioEntity15GetAudioPedTypeEPc
public loc_4e3c70
public loc_4e3c80
public loc_4e3ca4
public loc_4e3ca8
public loc_4e3cad
public loc_4e3cc0
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity15GetAudioPedTypeEPc:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4e3c70:
mov esi, dword ptr [edi*4 + _voiceTypes]
mov ecx, ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e3c80:
mov al, byte ptr [ecx]
mov bl, byte ptr [esi]
mov dl, al
db 03Ah,0C3h ; cmp al, bl
jne short loc_4e3ca8
test dl, dl
je short loc_4e3ca4
mov al, byte ptr [ecx + 1]
mov bl, byte ptr [esi + 1]
mov dl, al
db 03Ah,0C3h ; cmp al, bl
jne short loc_4e3ca8
add ecx, 2
add esi, 2
test dl, dl
jne short loc_4e3c80
loc_4e3ca4:
xor ecx, ecx
jmp short loc_4e3cad
loc_4e3ca8:
sbb ecx, ecx
sbb ecx, -1
loc_4e3cad:
test ecx, ecx
je short loc_4e3cc0
inc edi
cmp edi, 6
jl short loc_4e3c70
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
ret
loc_4e3cc0:
mov ax, di
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
