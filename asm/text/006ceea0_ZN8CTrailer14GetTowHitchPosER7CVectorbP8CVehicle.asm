.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
public _ZN8CTrailer14GetTowHitchPosER7CVectorbP8CVehicle
public loc_6ceee1
public loc_6cef6d
public loc_6cef78
.text segment byte public use32 'CODE'
_ZN8CTrailer14GetTowHitchPosER7CVectorbP8CVehicle:
movsx eax, word ptr [ecx + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 05Ch]
sub esp, 0Ch
push ebx
add eax, 06Ch
mov ebx, dword ptr [eax]
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, esi
mov dword ptr [edi], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_6ceee1
cmp word ptr [eax + 022h], 020Dh
je near ptr loc_6cef6d
loc_6ceee1:
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6cef78
fld dword ptr [esi + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cef78
fld dword ptr [esi + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cef78
mov al, byte ptr [esp + 020h]
test al, al
je short loc_6cef6d
mov dword ptr [esi], 0
mov edx, dword ptr [edx + 014h]
fld dword ptr [edx + 010h]
push esi
fadd dword ptr ds:[fOne]
lea eax, [esp + 010h]
fstp dword ptr [esi + 4]
fld dword ptr ds:[unk_858b8c]
fsub dword ptr [ecx + 0898h]
fstp dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 014h]
push ecx
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
pop edi
mov dword ptr [esi + 8], eax
pop esi
mov al, 1
pop ebx
add esp, 0Ch
ret 0Ch
loc_6cef6d:
pop edi
pop esi
xor al, al
pop ebx
add esp, 0Ch
ret 0Ch
loc_6cef78:
mov ecx, dword ptr [ecx + 014h]
push esi
push ecx
lea ecx, [esp + 014h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
pop edi
mov dword ptr [esi + 8], edx
pop esi
mov al, 1
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
