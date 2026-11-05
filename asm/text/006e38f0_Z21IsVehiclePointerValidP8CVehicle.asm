.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _Z21IsVehiclePointerValidP8CVehicle
public loc_6e3923
public loc_6e3928
public loc_6e3940
.text segment byte public use32 'CODE'
_Z21IsVehiclePointerValidP8CVehicle:
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, edi
sub ecx, edx
mov eax, 06572EC3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_6e3923
cmp edx, dword ptr [esi + 8]
jge short loc_6e3923
mov ecx, dword ptr [esi + 4]
cmp byte ptr [edx + ecx*1], 0
jns short loc_6e3928
loc_6e3923:
pop edi
xor al, al
pop esi
ret
loc_6e3928:
cmp dword ptr [edi + 0590h], 8
je short loc_6e3940
mov eax, dword ptr [edi + 0B0h]
test eax, eax
jne short loc_6e3940
pop edi
xor eax, eax
pop esi
ret
loc_6e3940:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
