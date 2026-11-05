.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern sub_45b730:near
public sub_45cd10
public loc_45cd82
public loc_45cdaa
.text segment byte public use32 'CODE'
sub_45cd10:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
mov esi, ecx
push edi
mov byte ptr [esi], 012h
call near ptr sub_45b730
mov ecx, dword ptr [edi + 05A4h]
mov dword ptr [esi + 034h], ecx
mov edx, dword ptr [edi + 05A8h]
mov dword ptr [esi + 038h], edx
mov eax, dword ptr [edi + 05ACh]
mov dword ptr [esi + 03Ch], eax
mov cl, byte ptr [edi + 05C0h]
mov byte ptr [esi + 048h], cl
mov dword ptr [esi + 040h], 0
mov dword ptr [esi + 044h], 0
mov eax, dword ptr [edi + 05D0h]
test eax, eax
je short loc_45cd82
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
sub eax, dword ptr [edx]
mov ecx, eax
mov eax, 06572EC3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
lea ecx, [eax + edx*1 + 1]
mov dword ptr [esi + 040h], ecx
loc_45cd82:
mov edi, dword ptr [edi + 05D4h]
test edi, edi
je short loc_45cdaa
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
sub edi, dword ptr [edx]
mov eax, 06572EC3h
imul edi
sar edx, 6
mov eax, edx
shr eax, 01Fh
lea ecx, [eax + edx*1 + 1]
mov dword ptr [esi + 044h], ecx
loc_45cdaa:
pop edi
pop esi
ret 8
db 090h
.text ends
end
