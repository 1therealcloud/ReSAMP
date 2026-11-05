.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
public _ZN17CPedSaveStructure9ConstructEP4CPed
public loc_5d43e2
public loc_5d43e5
public loc_5d4461
public loc_5d448d
.text segment byte public use32 'CODE'
_ZN17CPedSaveStructure9ConstructEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
je short loc_5d43e2
add eax, 030h
jmp short loc_5d43e5
loc_5d43e2:
lea eax, [esi + 4]
loc_5d43e5:
mov edi, dword ptr [eax]
mov edx, ecx
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esi + 0540h]
mov dword ptr [ecx + 0Ch], edx
mov eax, dword ptr [esi + 0548h]
mov dword ptr [ecx + 010h], eax
mov dl, byte ptr [esi + 0484h]
mov byte ptr [ecx + 0180h], dl
mov al, byte ptr [esi + 0718h]
mov byte ptr [ecx + 0181h], al
mov dl, byte ptr [esi + 02Fh]
mov byte ptr [ecx + 0182h], dl
mov al, byte ptr [esi + 072Dh]
mov byte ptr [ecx + 0188h], al
mov dl, byte ptr [esi + 072Eh]
mov byte ptr [ecx + 0189h], dl
mov dword ptr [ecx + 0184h], 0FFFFFFFFh
mov eax, dword ptr [esi + 078Ch]
test eax, eax
je short loc_5d448d
mov edx, eax
mov edi, dword ptr [edx + 038h]
test edi, edi
je short loc_5d4461
mov edx, edi
loc_5d4461:
push ebx
mov bl, byte ptr [edx + 032h]
test bl, bl
pop ebx
je short loc_5d448d
mov edx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
sub eax, dword ptr [edx]
mov edi, eax
mov eax, 088888889h
imul edi
add edx, edi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [ecx + 0184h], edx
loc_5d448d:
lea edi, [ecx + 014h]
add esi, 05A0h
mov ecx, 05Bh
rep movsd
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
