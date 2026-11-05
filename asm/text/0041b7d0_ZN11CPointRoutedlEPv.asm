.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools18ms_pPointRoutePoolE:byte
public _ZN11CPointRoutedlEPv
public loc_41b7ff
.text segment byte public use32 'CODE'
_ZN11CPointRoutedlEPv:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools18ms_pPointRoutePoolE]
sub ecx, dword ptr [esi]
mov eax, 051EB851Fh
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [edx + ecx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_41b7ff
mov dword ptr [esi + 0Ch], edx
loc_41b7ff:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
