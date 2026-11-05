.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CProjectileInfo26RemoveDetonatorProjectilesEv:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN6CWorld12UseDetonatorEP7CEntity
public loc_5660d0
public loc_566126
public loc_56612c
.text segment byte public use32 'CODE'
_ZN6CWorld12UseDetonatorEP7CEntity:
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ebp + 8]
test esi, esi
je short loc_56612c
push ebx
mov ebx, dword ptr [esp + 010h]
push edi
mov edi, esi
imul edi, edi, 0A18h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5660d0:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 0A18h
test cl, cl
js short loc_566126
mov eax, dword ptr [ebp]
add eax, edi
je short loc_566126
mov dl, byte ptr [eax + 04A8h]
mov cl, dl
and cl, 7
cmp cl, 3
jne short loc_566126
mov ecx, dword ptr [eax + 04CCh]
cmp ecx, ebx
jne short loc_566126
and dl, 0F8h
mov byte ptr [eax + 04A8h], dl
mov word ptr [eax + 04DEh], 01F4h
add eax, 04E0h
test ecx, ecx
mov dword ptr [eax], ecx
je short loc_566126
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_566126:
test esi, esi
jne short loc_5660d0
pop edi
pop ebx
loc_56612c:
pop esi
pop ebp
jmp near ptr _ZN15CProjectileInfo26RemoveDetonatorProjectilesEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
