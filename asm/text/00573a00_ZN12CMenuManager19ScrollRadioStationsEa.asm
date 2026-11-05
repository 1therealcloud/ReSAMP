.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine11RetuneRadioEa:near
extern _ZN12CAudioEngine21IsCutsceneTrackActiveEv:near
extern _ZN12CMenuManager12SaveSettingsEv:near
public _ZN12CMenuManager19ScrollRadioStationsEa
public loc_573a2e
public loc_573a38
public loc_573a4f
.text segment byte public use32 'CODE'
_ZN12CMenuManager19ScrollRadioStationsEa:
push esi
mov esi, ecx
mov al, byte ptr [esi + 052h]
test al, al
je short loc_573a4f
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine21IsCutsceneTrackActiveEv
test al, al
jne short loc_573a4f
mov al, byte ptr [esp + 8]
mov cl, byte ptr [esi + 052h]
add cl, al
mov al, cl
test al, al
mov byte ptr [esi + 052h], cl
jg short loc_573a2e
mov byte ptr [esi + 052h], 0Dh
loc_573a2e:
cmp byte ptr [esi + 052h], 0Eh
jl short loc_573a38
mov byte ptr [esi + 052h], 1
loc_573a38:
xor ecx, ecx
mov cl, byte ptr [esi + 052h]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine11RetuneRadioEa
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
loc_573a4f:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
