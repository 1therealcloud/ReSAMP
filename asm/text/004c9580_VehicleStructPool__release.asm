.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE:byte
public _VehicleStructPool__release
public loc_4c95af
.text segment byte public use32 'CODE'
_VehicleStructPool__release:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE]
sub ecx, dword ptr [esi]
mov eax, 0532AE21Dh
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 8
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
jge short loc_4c95af
mov dword ptr [esi + 0Ch], edx
loc_4c95af:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
