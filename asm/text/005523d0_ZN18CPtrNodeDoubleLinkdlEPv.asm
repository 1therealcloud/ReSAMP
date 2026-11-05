.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools25ms_pPtrNodeDoubleLinkPoolE:byte
public _ZN18CPtrNodeDoubleLinkdlEPv
public loc_5523fe
.text segment byte public use32 'CODE'
_ZN18CPtrNodeDoubleLinkdlEPv:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools25ms_pPtrNodeDoubleLinkPoolE]
sub ecx, dword ptr [esi]
mov eax, 02AAAAAABh
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_5523fe
mov dword ptr [esi + 0Ch], edx
loc_5523fe:
pop esi
ret
.text ends
end
