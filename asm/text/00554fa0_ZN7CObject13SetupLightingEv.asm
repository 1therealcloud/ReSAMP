.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Scene:byte
extern _Z19ActivateDirectionalv:near
extern _Z36WorldReplaceNormalLightsWithScorchedP7RpWorldf:near
extern sub_553e40:near
public _ZN7CObject13SetupLightingEv
public loc_554fc3
public loc_554fdc
.text segment byte public use32 'CODE'
_ZN7CObject13SetupLightingEv:
push esi
mov esi, ecx
test dword ptr [esi + 040h], 020000000h
je short loc_554fc3
mov eax, dword ptr ds:[Scene]
push 03E3851ECh
push eax
call near ptr _Z36WorldReplaceNormalLightsWithScorchedP7RpWorldf
add esp, 8
mov al, 1
pop esi
ret
loc_554fc3:
test dword ptr [esi + 01Ch], 010000000h
je short loc_554fdc
call near ptr _Z19ActivateDirectionalv
push esi
call near ptr sub_553e40
add esp, 4
pop esi
ret
loc_554fdc:
xor al, al
pop esi
ret
.text ends
end
