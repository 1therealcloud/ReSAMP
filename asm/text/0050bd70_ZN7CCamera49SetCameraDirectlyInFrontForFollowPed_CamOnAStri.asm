.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN8CGeneral11GetATanOfXYEff:near
public _ZN7CCamera49SetCameraDirectlyInFrontForFollowPed_CamOnAStringEv
public loc_50bd9e
.text segment byte public use32 'CODE'
_ZN7CCamera49SetCameraDirectlyInFrontForFollowPed_CamOnAStringEv:
push esi
mov esi, ecx
push -1
mov byte ptr [esi + 01Bh], 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_50bd9e
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
push ecx
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esi + 0120h]
add esp, 8
loc_50bd9e:
pop esi
ret
.text ends
end
