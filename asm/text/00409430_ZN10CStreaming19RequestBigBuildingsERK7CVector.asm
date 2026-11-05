.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern _ZN9CRenderer21ShouldModelBeStreamedEP7CEntityRK7CVectorf:near
extern unk_b6f97c:byte
public _ZN10CStreaming19RequestBigBuildingsERK7CVector
public loc_409456
public loc_40949a
public loc_4094a0
.text segment byte public use32 'CODE'
_ZN10CStreaming19RequestBigBuildingsERK7CVector:
push ecx
mov eax, dword ptr ds:[unk_b6f97c]
fld dword ptr [eax + 084h]
push ebp
mov ebp, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
fstp dword ptr [esp + 8]
je short loc_4094a0
push ebx
mov ebx, edi
push esi
imul ebx, ebx, 038h
loc_409456:
mov ecx, dword ptr [ebp + 4]
mov al, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebx, 038h
test al, al
js short loc_40949a
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_40949a
mov eax, dword ptr [esi + 01Ch]
test ah, 1
je short loc_40949a
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
push edx
push eax
push esi
call near ptr _ZN9CRenderer21ShouldModelBeStreamedEP7CEntityRK7CVectorf
add esp, 0Ch
test al, al
je short loc_40949a
movsx ecx, word ptr [esi + 022h]
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_40949a:
test edi, edi
jne short loc_409456
pop esi
pop ebx
loc_4094a0:
pop edi
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
