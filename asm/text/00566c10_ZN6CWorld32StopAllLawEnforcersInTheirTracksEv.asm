.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CWorld32StopAllLawEnforcersInTheirTracksEv
public loc_566c30
public loc_566c7e
public loc_566c83
.text segment byte public use32 'CODE'
_ZN6CWorld32StopAllLawEnforcersInTheirTracksEv:
sub esp, 0Ch
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_566c83
mov edx, eax
imul edx, edx, 0A18h
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_566c30:
mov ecx, dword ptr [esi + 4]
dec eax
sub edx, 0A18h
test byte ptr [eax + ecx*1], 080h
jne short loc_566c7e
mov ecx, dword ptr [esi]
add ecx, edx
je short loc_566c7e
test byte ptr [ecx + 0428h], 1
je short loc_566c7e
mov dword ptr [esp + 8], 0
mov edi, dword ptr [esp + 8]
add ecx, 044h
mov dword ptr [ecx], edi
mov dword ptr [esp + 0Ch], 0
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edi
mov dword ptr [esp + 010h], 0
mov edi, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edi
loc_566c7e:
test eax, eax
jne short loc_566c30
pop edi
loc_566c83:
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
