.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CEventDamage24DoInformVehicleOccupantsEP4CPed
public loc_4adaf2
.text segment byte public use32 'CODE'
_ZNK12CEventDamage24DoInformVehicleOccupantsEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 028h]
test eax, eax
jne short loc_4adaf2
xor al, al
pop esi
ret 4
loc_4adaf2:
cmp dword ptr [esi + 01Ch], 035h
setne al
pop esi
ret 4
db 090h,090h,090h
.text ends
end
