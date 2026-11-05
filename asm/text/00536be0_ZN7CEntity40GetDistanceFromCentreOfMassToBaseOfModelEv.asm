.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN8CVehicle18m_aSpecialColModelE:byte
public _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
public loc_536c07
.text segment byte public use32 'CODE'
_ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
jne short loc_536c07
mov al, byte ptr [ecx + 048Bh]
cmp al, 0FFh
jle short loc_536c07
movsx eax, al
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset _ZN8CVehicle18m_aSpecialColModelE
fld dword ptr [eax + 8]
fchs
ret
loc_536c07:
movsx ecx, word ptr [ecx + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 8]
fchs
ret
db 090h,090h,090h,090h,090h
.text ends
end
