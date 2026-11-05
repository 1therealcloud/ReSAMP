.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_TRAFFICLIGHTS:byte
extern MI_TRAFFICLIGHTS_MIAMI:byte
extern MI_TRAFFICLIGHTS_VEGAS:byte
extern MI_TRAFFICLIGHTS_VERTICAL:byte
extern _miCjTrafficLight3:byte
extern _miCjTrafficLight4:byte
extern _miCjTrafficLight5:byte
extern _miGayTrafficLight:byte
extern _miMtraffic2:byte
public _ZN14CTrafficLights16IsMITrafficLightEi
public loc_49d60a
.text segment byte public use32 'CODE'
_ZN14CTrafficLights16IsMITrafficLightEi:
movzx ecx, word ptr ds:[MI_TRAFFICLIGHTS]
mov eax, dword ptr [esp + 4]
cmp eax, ecx
je short loc_49d60a
movzx edx, word ptr ds:[MI_TRAFFICLIGHTS_VERTICAL]
cmp eax, edx
je short loc_49d60a
movzx ecx, word ptr ds:[MI_TRAFFICLIGHTS_MIAMI]
cmp eax, ecx
je short loc_49d60a
movzx edx, word ptr ds:[MI_TRAFFICLIGHTS_VEGAS]
cmp eax, edx
je short loc_49d60a
movzx ecx, word ptr ds:[_miMtraffic2]
cmp eax, ecx
je short loc_49d60a
movzx edx, word ptr ds:[_miCjTrafficLight3]
cmp eax, edx
je short loc_49d60a
movzx ecx, word ptr ds:[_miCjTrafficLight4]
cmp eax, ecx
je short loc_49d60a
movzx edx, word ptr ds:[_miGayTrafficLight]
cmp eax, edx
je short loc_49d60a
movzx ecx, word ptr ds:[_miCjTrafficLight5]
cmp eax, ecx
je short loc_49d60a
xor al, al
ret
loc_49d60a:
mov al, 1
ret
db 090h,090h,090h
.text ends
end
