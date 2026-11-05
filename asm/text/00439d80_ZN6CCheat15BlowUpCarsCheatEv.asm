.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CCheat15BlowUpCarsCheatEv
public loc_439d98
public loc_439dbc
public loc_439dc1
.text segment byte public use32 'CODE'
_ZN6CCheat15BlowUpCarsCheatEv:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_439dc1
push edi
mov edi, esi
imul edi, edi, 0A18h
loc_439d98:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 0A18h
test cl, cl
js short loc_439dbc
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_439dbc
mov edx, dword ptr [ecx]
push 0
push 0
call dword ptr [edx + 0A4h]
loc_439dbc:
test esi, esi
jne short loc_439d98
pop edi
loc_439dc1:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
