.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _sub_6E2E10
public loc_6e2e44
.text segment byte public use32 'CODE'
_sub_6E2E10:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
sub ecx, dword ptr [esi]
mov eax, 06572EC3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_6e2e44
cmp edx, dword ptr [esi + 8]
jge short loc_6e2e44
mov ecx, dword ptr [esi + 4]
mov al, byte ptr [edx + ecx*1]
shr al, 7
not al
and al, 1
pop esi
ret
loc_6e2e44:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
