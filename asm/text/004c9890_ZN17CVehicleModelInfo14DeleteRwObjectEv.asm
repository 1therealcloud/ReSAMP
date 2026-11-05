.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo14DeleteRwObjectEv:near
extern _ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE:byte
extern _ZN17CVehicleModelInfo17CVehicleStructureD2Ev:near
public _ZN17CVehicleModelInfo14DeleteRwObjectEv
public loc_4c98d2
public loc_4c98d9
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo14DeleteRwObjectEv:
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 05Ch]
test esi, esi
je short loc_4c98d9
push ebx
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo17CVehicleStructureD2Ev
mov ecx, dword ptr ds:[_ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE]
sub esi, dword ptr [ecx]
mov eax, 0532AE21Dh
imul esi
sar edx, 8
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop ebx
jge short loc_4c98d2
mov dword ptr [ecx + 0Ch], edx
loc_4c98d2:
mov dword ptr [edi + 05Ch], 0
loc_4c98d9:
mov ecx, edi
pop edi
pop esi
jmp near ptr _ZN15CClumpModelInfo14DeleteRwObjectEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
