.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CVehicle__allocateByHandle:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN8CVehiclenwEji
.text segment byte public use32 'CODE'
_ZN8CVehiclenwEji:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx]
push esi
mov esi, eax
sar esi, 8
imul esi, esi, 0A18h
push eax
add esi, edx
call near ptr _CPool_CVehicle__allocateByHandle
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
