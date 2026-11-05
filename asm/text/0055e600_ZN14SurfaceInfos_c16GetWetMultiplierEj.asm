.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather8WetRoadsE:byte
extern fOne:byte
extern unk_858c58:byte
public _ZN14SurfaceInfos_c16GetWetMultiplierEj
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c16GetWetMultiplierEj:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
movsx ecx, byte ptr [ecx + eax*4 + 091h]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c58]
fmul dword ptr ds:[_ZN8CWeather8WetRoadsE]
fadd dword ptr ds:[fOne]
ret 4
db 090h,090h,090h,090h
.text ends
end
