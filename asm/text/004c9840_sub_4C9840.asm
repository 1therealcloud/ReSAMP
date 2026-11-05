.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE:byte
extern _ZN17CVehicleModelInfo17CVehicleStructureD2Ev:near
public _sub_4C9840
public loc_4c9885
public loc_4c9887
.text segment byte public use32 'CODE'
_sub_4C9840:
push esi
push edi
mov edi, ecx
call near ptr _ZN17CVehicleModelInfo17CVehicleStructureD2Ev
test byte ptr [esp + 0Ch], 1
je short loc_4c9885
mov esi, dword ptr ds:[_ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE]
mov edx, dword ptr [esi]
mov ecx, edi
sub ecx, edx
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
mov eax, edi
jge short loc_4c9887
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_4c9885:
mov eax, edi
loc_4c9887:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
