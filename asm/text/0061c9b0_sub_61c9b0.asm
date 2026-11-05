.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
public sub_61c9b0
public loc_61ca08
public loc_61ca35
public loc_61ca41
public loc_61ca48
public loc_61ca4f
public loc_61ca56
public loc_61ca6c
public loc_61caae
public loc_61cac3
public loc_61cacc
public loc_61cae8
public loc_61cafd
public loc_61cb06
public loc_61cb22
public loc_61cb37
public loc_61cb42
public loc_61cb5e
public loc_61cb73
public loc_61cb7a
.text segment byte public use32 'CODE'
sub_61c9b0:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 018h]
push edi
push 029h
push eax
mov dword ptr [esp + 01Ch], ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 02Ah
push ecx
mov ebp, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
push 02Bh
push edx
mov edi, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebx, eax
mov eax, dword ptr [esi + 018h]
push 02Ch
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
mov eax, dword ptr [esp + 034h]
mov dl, byte ptr [eax + 026h]
add esp, 020h
test dl, dl
jne short loc_61ca08
mov dl, byte ptr [eax + 024h]
test dl, dl
je short loc_61ca35
loc_61ca08:
mov edx, dword ptr [esi + 0480h]
fld dword ptr [edx + 010h]
fld dword ptr [edx + 0Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_61ca6c
mov eax, dword ptr [esp + 014h]
loc_61ca35:
test ebp, ebp
mov edx, 0C1000000h
je short loc_61ca41
mov dword ptr [ebp + 01Ch], edx
loc_61ca41:
test edi, edi
je short loc_61ca48
mov dword ptr [edi + 01Ch], edx
loc_61ca48:
test ebx, ebx
je short loc_61ca4f
mov dword ptr [ebx + 01Ch], edx
loc_61ca4f:
test ecx, ecx
je short loc_61ca56
mov dword ptr [ecx + 01Ch], edx
loc_61ca56:
pop edi
pop esi
pop ebp
mov byte ptr [eax + 024h], 0
mov byte ptr [eax + 027h], 0
mov byte ptr [eax + 026h], 0
pop ebx
add esp, 8
ret 4
loc_61ca6c:
fld dword ptr [edx + 010h]
fabs
fld dword ptr [edx + 0Ch]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [edx + 0Ch]
fstp dword ptr [esp + 01Ch]
fmul dword ptr [edx + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61cacc
test edi, edi
je short loc_61caae
mov dword ptr [edi + 018h], 0
loc_61caae:
test ecx, ecx
jne short loc_61cac3
push 02Ch
push ecx
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov ecx, eax
loc_61cac3:
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 018h], edx
jmp short loc_61cb06
loc_61cacc:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_61cb06
test ecx, ecx
je short loc_61cae8
mov dword ptr [ecx + 018h], 0
loc_61cae8:
test edi, edi
jne short loc_61cafd
mov eax, dword ptr [esi + 018h]
push 02Ah
push edi
push eax
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov edi, eax
loc_61cafd:
fld dword ptr [esp + 01Ch]
fchs
fstp dword ptr [edi + 018h]
loc_61cb06:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_61cb42
test ebx, ebx
je short loc_61cb22
mov dword ptr [ebx + 018h], 0
loc_61cb22:
test ebp, ebp
jne short loc_61cb37
mov ecx, dword ptr [esi + 018h]
push 029h
push ebp
push ecx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov ebp, eax
loc_61cb37:
fld dword ptr [esp + 010h]
fchs
fstp dword ptr [ebp + 018h]
jmp short loc_61cb7a
loc_61cb42:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61cb7a
test ebp, ebp
je short loc_61cb5e
mov dword ptr [ebp + 018h], 0
loc_61cb5e:
test ebx, ebx
jne short loc_61cb73
mov edx, dword ptr [esi + 018h]
push 02Bh
push ebx
push edx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov ebx, eax
loc_61cb73:
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebx + 018h], eax
loc_61cb7a:
mov eax, dword ptr [esp + 014h]
mov cl, byte ptr [eax + 026h]
pop edi
pop esi
pop ebp
mov byte ptr [eax + 024h], 1
mov byte ptr [eax + 027h], cl
mov byte ptr [eax + 026h], 0
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
