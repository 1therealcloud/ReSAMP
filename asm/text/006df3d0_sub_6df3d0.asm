.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CColModel__createColData_noinit:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN8CVehicle18m_aSpecialColModelE:byte
extern _ZN8CVehicle20m_aSpecialColVehicleE:byte
extern _ZN9CColModelaSERKS_:near
extern sub_4185a0:near
extern unk_c1cb68:byte
extern unk_c1cb78:byte
extern unk_c1cb7c:byte
extern unk_c1cb80:byte
extern unk_c1cb84:byte
extern unk_c1cca4:byte
public sub_6df3d0
public loc_6df3ed
public loc_6df3f0
public loc_6df406
public loc_6df451
.text segment byte public use32 'CODE'
sub_6df3d0:
push esi
mov esi, ecx
mov al, byte ptr [esi + 048Bh]
cmp al, 0FFh
jle short loc_6df3ed
movsx eax, al
cmp dword ptr [eax*4 + _ZN8CVehicle20m_aSpecialColVehicleE], esi
jne short loc_6df3ed
mov al, 1
pop esi
ret
loc_6df3ed:
push ebx
xor ebx, ebx
loc_6df3f0:
mov eax, dword ptr [ebx*4 + _ZN8CVehicle20m_aSpecialColVehicleE]
test eax, eax
je short loc_6df406
inc ebx
cmp ebx, 4
jl short loc_6df3f0
pop ebx
xor al, al
pop esi
ret
loc_6df406:
mov edx, dword ptr [esi + 040h]
push ebp
lea eax, [ebx*4 + _ZN8CVehicle20m_aSpecialColVehicleE]
push edi
or edx, 04000000h
mov byte ptr [esi + 048Bh], bl
mov dword ptr [esi + 040h], edx
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
lea edi, [ebx + ebx*2]
shl edi, 4
lea ebp, [edi + _ZN8CVehicle18m_aSpecialColModelE]
push ebp
call near ptr sub_4185a0
mov eax, dword ptr [edi + unk_c1cca4]
add esp, 4
test eax, eax
jne short loc_6df451
mov ecx, ebp
call near ptr CColModel__createColData_noinit
loc_6df451:
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
push eax
mov ecx, ebp
call near ptr _ZN9CColModelaSERKS_
pop edi
lea eax, [ebx + ebx*4]
shl eax, 3
xor ecx, ecx
pop ebp
pop ebx
mov dword ptr [eax + unk_c1cb68], 042C80000h
mov dword ptr [eax + unk_c1cb78], ecx
mov dword ptr [eax + unk_c1cb7c], ecx
mov dword ptr [eax + unk_c1cb80], ecx
mov dword ptr [eax + unk_c1cb84], ecx
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
