.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld7PlayersE:byte
public _ZN6CWorld32FindPlayerSlotWithVehiclePointerEP7CEntity
public loc_564010
public loc_56401e
public loc_56402f
.text segment byte public use32 'CODE'
_ZN6CWorld32FindPlayerSlotWithVehiclePointerEP7CEntity:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
mov ecx, offset _ZN6CWorld7PlayersE
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_564010:
mov edx, dword ptr [ecx]
test edx, edx
je short loc_56401e
cmp dword ptr [edx + 058Ch], esi
je short loc_56402f
loc_56401e:
add ecx, 0190h
inc eax
cmp ecx, offset _ZN6CWorld11ms_aSectorsE
jl short loc_564010
xor eax, eax
loc_56402f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
