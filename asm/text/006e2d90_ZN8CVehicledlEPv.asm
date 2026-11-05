.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN8CVehicledlEPv
public loc_6e2dbf
.text segment byte public use32 'CODE'
_ZN8CVehicledlEPv:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
sub ecx, dword ptr [esi]
mov eax, 06572EC3h
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_6e2dbf
mov dword ptr [esi + 0Ch], edx
loc_6e2dbf:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
