.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity36IsGlobalContextImportantForStreamingEs
public loc_4e4540
public loc_4e4545
public loc_4e454c
public loc_4e4554
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity36IsGlobalContextImportantForStreamingEs:
mov ax, word ptr [ecx + 092h]
db 066h,03Dh,04h,00h ; cmp ax, 4
db 074h,023h ; je 0x4e4540
db 066h,03Dh,02h,00h ; cmp ax, 2
db 074h,01Dh ; je 0x4e4540
movsx eax, word ptr [esp + 4]
add eax, -0Dh
cmp eax, 09Eh
db 077h,013h ; ja 0x4e4545
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4e4554]
dd offset loc_4e4554
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e454c]
dd offset loc_4e454c
loc_4e4540:
mov al, 1
ret 4
loc_4e4545:
xor al, al
ret 4
mov edi, edi
loc_4e454c:
dd offset loc_4e4540
dd offset loc_4e4545
loc_4e4554:
db 00h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
