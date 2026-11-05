.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo11ms_lightsOnE:byte
extern _ZN17CVehicleModelInfo13ms_currentColE:byte
extern _ZN17CVehicleModelInfo16ms_pRemapTextureE:byte
extern _ZN17CVehicleModelInfo17ms_pLightsTextureE:byte
extern _ZN17CVehicleModelInfo19ms_pLightsOnTextureE:byte
extern _ZN17CVehicleModelInfo21ms_vehicleColourTableE:byte
extern gLightSurfProps:byte
extern unk_8a6460:byte
extern unk_8a6464:byte
extern unk_b4e3f1:byte
extern unk_b4e3f2:byte
extern unk_b4e3f3:byte
extern unk_b4e481:byte
extern unk_b4e482:byte
public _ZN17CVehicleModelInfo22SetEditableMaterialsCBEP10RpMaterialPv
public loc_4c8269
public loc_4c8286
public loc_4c8295
public loc_4c82a4
public loc_4c82b1
public loc_4c8337
public loc_4c8348
public loc_4c8359
public loc_4c836a
public loc_4c8379
public loc_4c83aa
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo22SetEditableMaterialsCBEP10RpMaterialPv:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN17CVehicleModelInfo16ms_pRemapTextureE]
push ebx
push esi
mov esi, dword ptr [eax + 4]
lea edx, [eax + 4]
and esi, 0FFFFFFh
test ecx, ecx
mov ecx, dword ptr [esp + 010h]
push edi
je short loc_4c8269
mov edi, dword ptr [eax]
test edi, edi
je short loc_4c8269
cmp byte ptr [edi + 010h], 023h
jne short loc_4c8269
mov edi, dword ptr [ecx]
mov dword ptr [edi], eax
mov ebx, dword ptr [ecx]
add ebx, 4
mov dword ptr [ecx], ebx
mov edi, ebx
mov ebx, dword ptr [eax]
mov dword ptr [edi], ebx
add dword ptr [ecx], 4
mov edi, dword ptr ds:[_ZN17CVehicleModelInfo16ms_pRemapTextureE]
mov dword ptr [eax], edi
loc_4c8269:
mov edi, dword ptr [eax]
cmp edi, dword ptr ds:[_ZN17CVehicleModelInfo17ms_pLightsTextureE]
jne near ptr loc_4c8337
or edi, 0FFFFFFFFh
cmp esi, 0AFFFh
jne short loc_4c8286
xor edi, edi
jmp short loc_4c82b1
loc_4c8286:
cmp esi, 0C8FF00h
jne short loc_4c8295
mov edi, 1
jmp short loc_4c82b1
loc_4c8295:
cmp esi, 0FFB9h
jne short loc_4c82a4
mov edi, 2
jmp short loc_4c82b1
loc_4c82a4:
cmp esi, 03CFFh
jne short loc_4c82b1
mov edi, 3
loc_4c82b1:
mov esi, dword ptr [ecx]
mov dword ptr [esi], edx
mov esi, dword ptr [ecx]
add esi, 4
mov dword ptr [ecx], esi
mov ebx, dword ptr [edx]
mov dword ptr [esi], ebx
add dword ptr [ecx], 4
mov esi, dword ptr [edx]
or esi, 0FFFFFFh
cmp edi, -1
mov dword ptr [edx], esi
je near ptr loc_4c83aa
mov dl, byte ptr [edi + _ZN17CVehicleModelInfo11ms_lightsOnE]
test dl, dl
je near ptr loc_4c83aa
mov edx, dword ptr [ecx]
mov dword ptr [edx], eax
mov edx, dword ptr [ecx]
add edx, 4
mov dword ptr [ecx], edx
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov ebx, dword ptr [ecx]
add ebx, 4
mov dword ptr [ecx], ebx
lea edx, [eax + 0Ch]
mov esi, ebx
mov dword ptr [esi], edx
mov edi, dword ptr [ecx]
add edi, 4
mov dword ptr [ecx], edi
mov esi, edi
mov edi, dword ptr [edx]
mov dword ptr [esi], edi
add dword ptr [ecx], 4
mov ecx, dword ptr ds:[_ZN17CVehicleModelInfo19ms_pLightsOnTextureE]
mov dword ptr [eax], ecx
mov ecx, dword ptr ds:[gLightSurfProps]
mov dword ptr [edx], ecx
mov ecx, dword ptr ds:[unk_8a6460]
pop edi
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr ds:[unk_8a6464]
pop esi
mov dword ptr [edx + 8], ecx
pop ebx
ret
loc_4c8337:
cmp esi, 0FF3Ch
jne short loc_4c8348
movzx esi, byte ptr ds:[_ZN17CVehicleModelInfo13ms_currentColE]
jmp short loc_4c8379
loc_4c8348:
cmp esi, 0AF00FFh
jne short loc_4c8359
movzx esi, byte ptr ds:[unk_b4e3f1]
jmp short loc_4c8379
loc_4c8359:
cmp esi, 0FFFF00h
jne short loc_4c836a
movzx esi, byte ptr ds:[unk_b4e3f2]
jmp short loc_4c8379
loc_4c836a:
cmp esi, 0FF00FFh
jne short loc_4c83aa
movzx esi, byte ptr ds:[unk_b4e3f3]
loc_4c8379:
mov edi, dword ptr [ecx]
mov dword ptr [edi], edx
mov ebx, dword ptr [ecx]
add ebx, 4
mov dword ptr [ecx], ebx
mov edi, ebx
mov ebx, dword ptr [edx]
mov dword ptr [edi], ebx
add dword ptr [ecx], 4
mov cl, byte ptr [esi*4 + _ZN17CVehicleModelInfo21ms_vehicleColourTableE]
mov byte ptr [edx], cl
mov dl, byte ptr [esi*4 + unk_b4e481]
mov byte ptr [eax + 5], dl
mov cl, byte ptr [esi*4 + unk_b4e482]
mov byte ptr [eax + 6], cl
loc_4c83aa:
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
