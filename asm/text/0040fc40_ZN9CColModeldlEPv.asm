.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools16ms_pColModelPoolE:byte
public _ZN9CColModeldlEPv
public loc_40fc6f
.text segment byte public use32 'CODE'
_ZN9CColModeldlEPv:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools16ms_pColModelPoolE]
sub ecx, dword ptr [esi]
mov eax, 02AAAAAABh
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [edx + ecx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_40fc6f
mov dword ptr [esi + 0Ch], edx
loc_40fc6f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
