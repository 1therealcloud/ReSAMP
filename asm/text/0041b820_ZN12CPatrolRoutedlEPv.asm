.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools19ms_pPatrolRoutePoolE:byte
public _ZN12CPatrolRoutedlEPv
public loc_41b851
.text segment byte public use32 'CODE'
_ZN12CPatrolRoutedlEPv:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools19ms_pPatrolRoutePoolE]
sub ecx, dword ptr [esi]
mov eax, 09C09C09Dh
imul ecx
add edx, ecx
mov ecx, dword ptr [esi + 4]
sar edx, 8
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [edx + ecx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_41b851
mov dword ptr [esi + 0Ch], edx
loc_41b851:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
