.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern VehicleNames:byte
extern _carNamesEnd:byte
extern strncmp:near
public _ZN16cHandlingDataMgr13GetHandlingIdEPKc
public loc_6f4fe0
public loc_6f4ffc
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr13GetHandlingIdEPKc:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
xor edi, edi
mov esi, offset VehicleNames
mov edi, edi
loc_6f4fe0:
push 0Eh
push esi
push ebx
call near ptr strncmp
add esp, 0Ch
test eax, eax
je short loc_6f4ffc
add esi, 0Eh
inc edi
cmp esi, offset _carNamesEnd
jl short loc_6f4fe0
loc_6f4ffc:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
