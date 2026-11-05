.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CPlane19CountPlanesAndHelisEv
public loc_6cca70
public loc_6cca95
public loc_6cca96
public loc_6cca9c
.text segment byte public use32 'CODE'
_ZN6CPlane19CountPlanesAndHelisEv:
push edi
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ecx, dword ptr [edi + 8]
xor eax, eax
test ecx, ecx
je short loc_6cca9c
push ebx
mov ebx, dword ptr [edi + 4]
push esi
mov esi, ecx
imul esi, esi, 0A18h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6cca70:
mov dl, byte ptr [ebx + ecx*1 - 1]
dec ecx
sub esi, 0A18h
test dl, dl
js short loc_6cca96
mov edx, dword ptr [edi]
add edx, esi
je short loc_6cca96
mov edx, dword ptr [edx + 0594h]
cmp edx, 3
je short loc_6cca95
cmp edx, 4
jne short loc_6cca96
loc_6cca95:
inc eax
loc_6cca96:
test ecx, ecx
jne short loc_6cca70
pop esi
pop ebx
loc_6cca9c:
pop edi
ret
db 090h,090h
.text ends
end
