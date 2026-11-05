.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools23ms_pPedIntelligencePoolE:byte
public _PedIntelligencePool__release_0
public loc_60754f
.text segment byte public use32 'CODE'
_PedIntelligencePool__release_0:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools23ms_pPedIntelligencePoolE]
sub ecx, dword ptr [esi]
mov eax, 0634C0635h
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 8
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_60754f
mov dword ptr [esi + 0Ch], edx
loc_60754f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
