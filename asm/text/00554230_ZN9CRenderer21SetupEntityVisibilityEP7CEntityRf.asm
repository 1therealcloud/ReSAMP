.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__Sub:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CEntity16IsEntityOccludedEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer21AddEntityToRenderListEP7CEntityf:near
extern _ZN9CRenderer24SetupMapEntityVisibilityEP7CEntityP14CBaseModelInfofb:near
extern _ZN9CRenderer24ms_bRenderOutsideTunnelsE:byte
extern a1:byte
extern dummy_407000:near
extern g_blendDist_:byte
extern unk_858fd8:byte
extern unk_b6ec20:byte
extern unk_b6f04a:byte
extern unk_b6f081:byte
extern unk_b6f118:byte
extern unk_b6f1c4:byte
extern unk_b745c0:byte
extern unk_b76874:byte
extern unk_b76878:byte
extern unk_c7c724:byte
public _ZN9CRenderer21SetupEntityVisibilityEP7CEntityRf
public loc_554274
public loc_554286
public loc_55428e
public loc_554325
public loc_55437a
public loc_554380
public loc_55438c
public loc_5543ac
public loc_5543c0
public loc_5543f2
public loc_5543f5
public loc_55441c
public loc_554425
public loc_554431
public loc_554476
public loc_55448a
public loc_5544a8
public loc_5544b8
public loc_5544d1
public loc_554502
public loc_554538
public loc_55453b
public loc_554576
public loc_55457b
public loc_554587
public loc_55458a
public loc_554636
.text segment byte public use32 'CODE'
_ZN9CRenderer21SetupEntityVisibilityEP7CEntityRf:
sub esp, 014h
push esi
mov esi, dword ptr [esp + 01Ch]
movsx eax, word ptr [esi + 022h]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
mov byte ptr [esp + 0Ch], 1
jne short loc_55428e
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
js short loc_55428e
mov dl, byte ptr ds:[unk_b745c0]
test dl, dl
jne short loc_554274
test ecx, 040000000h
jne short loc_554286
loc_554274:
mov dl, byte ptr ds:[_ZN9CRenderer24ms_bRenderOutsideTunnelsE]
test dl, dl
jne short loc_55428e
test ecx, 040000000h
jne short loc_55428e
loc_554286:
pop edi
xor eax, eax
pop esi
add esp, 014h
ret
loc_55428e:
test eax, eax
mov edx, dword ptr [edi]
push ebx
mov ecx, edi
jne near ptr loc_554431
call dword ptr [edx + 010h]
cmp al, 5
je near ptr loc_554476
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp al, 4
je near ptr loc_554476
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
mov bl, 080h
jne near ptr loc_55438c
mov al, byte ptr ds:[unk_b6ec20]
test al, al
je near ptr loc_55438c
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_55438c
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
mov edi, dword ptr [ecx + unk_b6f1c4]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, 9
jne short loc_554325
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [eax + 0614h]
add esp, 8
db 084h,0CBh ; test bl, cl
jne short loc_55438c
loc_554325:
cmp edi, 3
je short loc_554380
mov ax, word ptr [esi + 022h]
cmp ax, 01B0h
je short loc_554380
cmp ax, 01B5h
je short loc_554380
mov cl, byte ptr ds:[unk_b6f04a]
test cl, cl
jne short loc_554380
test edi, edi
jne short loc_55437a
mov edx, dword ptr [esi + 0384h]
mov ecx, dword ptr [edx + 0CCh]
test ch, 040h
jne short loc_554380
cmp dword ptr [esi + 0590h], 5
jne short loc_55437a
cmp ax, 01C5h
je short loc_55437a
cmp ax, 01C6h
je short loc_55437a
cmp ax, 01AEh
je short loc_55437a
cmp ax, 01CCh
jne short loc_55438c
loc_55437a:
mov dword ptr ds:[a1], esi
loc_554380:
pop ebx
pop edi
mov eax, 2
pop esi
add esp, 014h
ret
loc_55438c:
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_55441c
test byte ptr [esi + 01Ch], bl
jne short loc_5543ac
mov eax, dword ptr ds:[unk_c7c724]
test eax, eax
je short loc_55441c
cmp word ptr [esi + 022h], 0
jne short loc_55441c
loc_5543ac:
mov ecx, esi
call near ptr dummy_407000
test al, al
jne short loc_5543c0
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
je short loc_55441c
loc_5543c0:
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_554380
mov ecx, esi
call near ptr _ZN7CEntity16IsEntityOccludedEv
test al, al
jne short loc_554380
mov eax, dword ptr [esi + 01Ch]
test ah, 040h
je short loc_554425
and eax, 0FFFF7FFFh
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5543f2
add eax, 030h
jmp short loc_5543f5
loc_5543f2:
lea eax, [esi + 4]
loc_5543f5:
push offset _ZN9CRenderer20ms_vecCameraPositionE
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
push ecx
fstp dword ptr [esp]
push esi
call near ptr _ZN9CRenderer21AddEntityToRenderListEP7CEntityf
add esp, 8
loc_55441c:
pop ebx
pop edi
xor eax, eax
pop esi
add esp, 014h
ret
loc_554425:
pop ebx
pop edi
mov eax, 1
pop esi
add esp, 014h
ret
loc_554431:
call dword ptr [edx + 010h]
cmp al, 3
jne near ptr loc_5544d1
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 014h]
movsx ebx, word ptr [eax + 2]
xor ecx, ecx
mov cl, byte ptr [eax + 1]
xor edx, edx
mov dl, byte ptr [eax]
push ecx
push edx
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
jne short loc_5544b8
cmp ebx, -1
je short loc_5544a8
mov eax, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_5544a8
mov byte ptr [esp + 010h], 0
loc_554476:
mov al, byte ptr [esi + 02Fh]
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edx, al
cmp edx, ecx
je short loc_55448a
cmp al, 0Dh
jne short loc_55441c
loc_55448a:
mov eax, dword ptr [esi + 030h]
test eax, eax
je near ptr loc_55457b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je near ptr loc_554576
lea eax, [ecx + 030h]
jmp near ptr loc_55458a
loc_5544a8:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
pop ebx
pop edi
xor eax, eax
pop esi
add esp, 014h
ret
loc_5544b8:
cmp ebx, -1
je short loc_554476
mov eax, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_554476
mov byte ptr [edi + 0Ch], 0FFh
jmp short loc_554476
loc_5544d1:
mov eax, dword ptr [esi + 01Ch]
test eax, 080000h
je short loc_554476
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je near ptr loc_55441c
test al, al
js short loc_554502
mov eax, dword ptr ds:[unk_c7c724]
test eax, eax
je near ptr loc_55441c
cmp word ptr [esi + 022h], 0
jne near ptr loc_55441c
loc_554502:
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_554380
mov ecx, esi
call near ptr _ZN7CEntity16IsEntityOccludedEv
test al, al
jne near ptr loc_554380
mov eax, dword ptr [esi + 01Ch]
test ah, 040h
je near ptr loc_554425
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_554538
add eax, 030h
jmp short loc_55453b
loc_554538:
lea eax, [esi + 4]
loc_55453b:
push offset _ZN9CRenderer20ms_vecCameraPositionE
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
push ecx
fstp dword ptr [esp]
push esi
call near ptr _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf
mov eax, dword ptr [esi + 01Ch]
add esp, 8
pop ebx
and eax, 0FFFF7FFFh
mov dword ptr [esi + 01Ch], eax
pop edi
xor eax, eax
pop esi
add esp, 014h
ret
loc_554576:
add eax, 4
jmp short loc_55458a
loc_55457b:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_554587
add eax, 030h
jmp short loc_55458a
loc_554587:
lea eax, [esi + 4]
loc_55458a:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
fsub dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], eax
fsub dword ptr ds:[unk_b76874]
mov ecx, dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_b76878]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 024h]
fstp dword ptr [ecx]
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 041h
jne short loc_554636
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [edi + 018h]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_858fd8]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_554636
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_554636
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858fd8]
fadd dword ptr [esp + 024h]
fstp dword ptr [ecx]
loc_554636:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
push edx
push eax
push edi
push esi
call near ptr _ZN9CRenderer24SetupMapEntityVisibilityEP7CEntityP14CBaseModelInfofb
add esp, 010h
pop ebx
pop edi
pop esi
add esp, 014h
ret
db 090h
.text ends
end
