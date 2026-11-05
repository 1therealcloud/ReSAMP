.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar13MapLegendListE:byte
extern _ZN6CRadar16MapLegendCounterE:byte
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern _ZN6CRadar21CalculateCachedSinCosEv:near
extern unk_ba86d6:byte
extern unk_baa24c:byte
public _ZN6CRadar15InitFrontEndMapEv
public loc_5859b0
.text segment byte public use32 'CODE'
_ZN6CRadar15InitFrontEndMapEv:
push ecx
push esi
push edi
call near ptr _ZN6CRadar21CalculateCachedSinCosEv
mov ecx, 057h
xor eax, eax
mov edi, offset _ZN6CRadar13MapLegendListE
rep stosd
stosw
mov dword ptr ds:[unk_baa24c], 0
mov dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE], 0
mov dword ptr ds:[_ZN6CRadar12m_radarRangeE], 0453AE000h
mov word ptr ds:[_ZN6CRadar16MapLegendCounterE], 0
mov esi, offset unk_ba86d6
mov edi, 6
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5859b0:
push 0
push 0
push 0
push 0
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov byte ptr [esi - 2], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esi - 1], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [esi], cl
mov dl, byte ptr [eax + 3]
mov byte ptr [esi + 1], dl
add esi, 4
dec edi
jne short loc_5859b0
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
