.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CReplay23m_VehiclePoolConversionE:byte
extern _ZN7CReplay28IsThisVehicleUsedInRecordingEi:near
public _ZN7CReplay36InitialiseVehiclePoolConversionTableEv
public loc_45efc0
public loc_45efd4
public loc_45efe1
public loc_45eff4
public loc_45effc
public loc_45f00b
.text segment byte public use32 'CODE'
_ZN7CReplay36InitialiseVehiclePoolConversionTableEv:
push ecx
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
push edi
or eax, 0FFFFFFFFh
mov ecx, 06Eh
mov edi, offset _ZN7CReplay23m_VehiclePoolConversionE
rep stosd
xor esi, esi
xor edi, edi
xor ebx, ebx
loc_45efc0:
mov eax, dword ptr [ebp + 4]
cmp byte ptr [edi + eax*1], 0
js short loc_45efd4
mov ecx, dword ptr [ebp]
add ecx, ebx
mov dword ptr [esp + 010h], ecx
jne short loc_45effc
loc_45efd4:
push esi
call near ptr _ZN7CReplay28IsThisVehicleUsedInRecordingEi
add esp, 4
test al, al
jne short loc_45eff4
loc_45efe1:
inc esi
cmp esi, 06Eh
je short loc_45f00b
push esi
call near ptr _ZN7CReplay28IsThisVehicleUsedInRecordingEi
add esp, 4
test al, al
je short loc_45efe1
loc_45eff4:
mov dword ptr [esi*4 + _ZN7CReplay23m_VehiclePoolConversionE], edi
inc esi
loc_45effc:
add ebx, 0A18h
inc edi
cmp ebx, 045650h
jl short loc_45efc0
loc_45f00b:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
