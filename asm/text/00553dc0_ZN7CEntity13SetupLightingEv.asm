.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19ActivateDirectionalv:near
extern _Z36SetLightColoursForPedsCarsAndObjectsf:near
extern _ZN12CPointLights29GenerateLightsAffectingObjectEPK7CVectorPfP7CEntity:near
extern unk_858b8c:byte
public _ZN7CEntity13SetupLightingEv
public loc_553ddd
public loc_553de0
public loc_553e01
.text segment byte public use32 'CODE'
_ZN7CEntity13SetupLightingEv:
push esi
mov esi, ecx
test dword ptr [esi + 01Ch], 010000000h
je short loc_553e01
call near ptr _Z19ActivateDirectionalv
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_553ddd
add eax, 030h
jmp short loc_553de0
loc_553ddd:
lea eax, [esi + 4]
loc_553de0:
push esi
push 0
push eax
call near ptr _ZN12CPointLights29GenerateLightsAffectingObjectEPK7CVectorPfP7CEntity
fmul dword ptr ds:[unk_858b8c]
add esp, 8
fstp dword ptr [esp]
call near ptr _Z36SetLightColoursForPedsCarsAndObjectsf
add esp, 4
mov al, 1
pop esi
ret
loc_553e01:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
