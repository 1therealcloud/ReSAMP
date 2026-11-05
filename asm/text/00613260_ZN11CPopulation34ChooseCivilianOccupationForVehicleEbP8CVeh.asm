.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern sub_610720:near
extern unk_8e4c00:byte
extern unk_8e4c20:byte
extern unk_8e4cd0:byte
extern unk_969157:byte
extern unk_969158:byte
extern unk_969159:byte
extern unk_96915a:byte
extern unk_96915c:byte
extern unk_96915d:byte
extern unk_969176:byte
extern unk_96917b:byte
public _ZN11CPopulation34ChooseCivilianOccupationForVehicleEbP8CVehicle
public loc_613284
public loc_613286
public loc_613290
public loc_6132c4
public loc_613337
public loc_61334c
public loc_61336d
public loc_613381
public loc_613395
public loc_6133a7
public loc_6133ab
public loc_6133e1
.text segment byte public use32 'CODE'
_ZN11CPopulation34ChooseCivilianOccupationForVehicleEbP8CVehicle:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, byte ptr [ecx + 04Dh]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 01Ch], 0
loc_613284:
xor ebx, ebx
loc_613286:
mov ebp, offset unk_8e4c00
jmp short loc_613290
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_613290:
mov esi, dword ptr [ebp]
test esi, esi
jl near ptr loc_6133ab
lea eax, [esi + esi*4]
cmp byte ptr [eax*4 + unk_8e4cd0], 1
jne near ptr loc_6133ab
cmp ebx, 4
je short loc_6132c4
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 8]
cmp edx, ebx
jne near ptr loc_6133ab
loc_6132c4:
mov al, byte ptr ds:[unk_969157]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_969158]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_969159]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_96915a]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_96915c]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_96915d]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_969176]
test al, al
jne short loc_613337
mov al, byte ptr ds:[unk_96917b]
test al, al
jne short loc_613337
push esi
call near ptr sub_610720
add esp, 4
test al, al
je near ptr loc_6133ab
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx edx, word ptr [eax + 030h]
mov ecx, dword ptr [esp + 010h]
mov eax, 1
shl eax, cl
db 085h,0D0h ; test eax, edx
je short loc_6133ab
loc_613337:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_61334c
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [ecx + 028h], 4
jne short loc_6133ab
loc_61334c:
cmp dword ptr [esp + 01Ch], 1
je near ptr loc_6133e1
mov eax, dword ptr [edi + 0460h]
xor cl, cl
test eax, eax
je short loc_61336d
movsx edx, word ptr [eax + 022h]
cmp edx, esi
jne short loc_61336d
mov cl, 1
loc_61336d:
mov eax, dword ptr [edi + 0464h]
test eax, eax
je short loc_613381
movsx eax, word ptr [eax + 022h]
cmp eax, esi
jne short loc_613381
mov cl, 1
loc_613381:
mov eax, dword ptr [edi + 0468h]
test eax, eax
je short loc_613395
movsx edx, word ptr [eax + 022h]
cmp edx, esi
jne short loc_613395
mov cl, 1
loc_613395:
mov eax, dword ptr [edi + 046Ch]
test eax, eax
je short loc_6133a7
movsx eax, word ptr [eax + 022h]
cmp eax, esi
je short loc_6133ab
loc_6133a7:
test cl, cl
je short loc_6133e1
loc_6133ab:
add ebp, 4
cmp ebp, offset unk_8e4c20
jl near ptr loc_613290
inc ebx
cmp ebx, 4
jle near ptr loc_613286
mov eax, dword ptr [esp + 01Ch]
inc eax
cmp eax, 2
mov dword ptr [esp + 01Ch], eax
jl near ptr loc_613284
pop edi
pop esi
pop ebp
mov eax, 7
pop ebx
pop ecx
ret
loc_6133e1:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
