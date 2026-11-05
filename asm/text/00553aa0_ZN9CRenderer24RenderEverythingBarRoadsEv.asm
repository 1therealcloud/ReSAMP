.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TheCamera:byte
extern _RwEngineInstance:byte
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf:near
extern _ZN5CGame8currAreaE:byte
extern _ZN7CCamera16GetLookDirectionEv:near
extern _ZN9CRenderer16RenderOneNonRoadEP7CEntity:near
extern _ZN9CRenderer18ms_aVisibleLodPtrsE:byte
extern _ZN9CRenderer19ms_nNoOfVisibleLodsE:byte
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer21ms_aVisibleEntityPtrsE:byte
extern _ZN9CRenderer23ms_nNoOfVisibleEntitiesE:byte
extern sub_733d90:near
extern unk_8cd814:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b76874:byte
extern unk_b76878:byte
public _ZN9CRenderer24RenderEverythingBarRoadsEv
public loc_553ae5
public loc_553b00
public loc_553b24
public loc_553b47
public loc_553b96
public loc_553ba9
public loc_553bb5
public loc_553bbe
public loc_553bca
public loc_553bcd
public loc_553c0b
public loc_553c0e
public loc_553c4a
public loc_553c51
public loc_553c5a
public loc_553c68
public loc_553cb0
public loc_553cca
.text segment byte public use32 'CODE'
_ZN9CRenderer24RenderEverythingBarRoadsEv:
push ecx
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
add esp, 018h
test eax, eax
jne short loc_553ae5
mov eax, dword ptr ds:[_RwEngineInstance]
push 08Ch
push 01Eh
call dword ptr [eax + 020h]
add esp, 8
loc_553ae5:
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
push esi
push edi
xor edi, edi
test eax, eax
jle near ptr loc_553c68
jmp short loc_553b00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_553b00:
mov esi, dword ptr [edi*4 + _ZN9CRenderer21ms_aVisibleEntityPtrsE]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jne short loc_553b24
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [edx + 013h], al
jne near ptr loc_553c5a
loc_553b24:
cmp al, 2
je short loc_553b47
cmp al, 3
jne near ptr loc_553c51
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
add esp, 4
cmp eax, 0FFh
je near ptr loc_553c51
loc_553b47:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_553ba9
cmp dword ptr [esi + 0590h], 5
jne short loc_553bb5
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
mov ax, word ptr [ecx + unk_b6f1a8]
db 066h,03Dh,0Eh,00h ; cmp ax, 0xe
je short loc_553ba9
db 066h,03Dh,010h,00h ; cmp ax, 0x10
jne short loc_553b96
mov ecx, offset TheCamera
call near ptr _ZN7CCamera16GetLookDirectionEv
cmp eax, 3
je short loc_553b96
mov ecx, offset TheCamera
call near ptr _ZN7CCamera16GetLookDirectionEv
test eax, eax
jne short loc_553ba9
loc_553b96:
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
add esp, 4
cmp eax, 0FFh
je short loc_553bbe
loc_553ba9:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_553c0b
add eax, 030h
jmp short loc_553c0e
loc_553bb5:
test dword ptr [esi + 040h], 08000000h
je short loc_553ba9
loc_553bbe:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_553bca
add eax, 030h
jmp short loc_553bcd
loc_553bca:
lea eax, [esi + 4]
loc_553bcd:
fld dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
push ecx
fsub dword ptr [eax]
fld dword ptr ds:[unk_b76874]
fsub dword ptr [eax + 4]
fld dword ptr ds:[unk_b76878]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp]
push esi
call near ptr sub_733d90
jmp short loc_553c4a
loc_553c0b:
lea eax, [esi + 4]
loc_553c0e:
fld dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
push ecx
fsub dword ptr [eax]
fld dword ptr ds:[unk_b76874]
fsub dword ptr [eax + 4]
fld dword ptr ds:[unk_b76878]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp]
push esi
call near ptr _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf
loc_553c4a:
add esp, 8
test al, al
jne short loc_553c5a
loc_553c51:
push esi
call near ptr _ZN9CRenderer16RenderOneNonRoadEP7CEntity
add esp, 4
loc_553c5a:
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
inc edi
cmp edi, eax
jl near ptr loc_553b00
loc_553c68:
mov eax, dword ptr ds:[Camera]
mov edx, dword ptr [eax + 090h]
push eax
mov dword ptr [esp + 0Ch], edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
fld dword ptr ds:[unk_8cd814]
mov eax, dword ptr ds:[Camera]
fadd dword ptr [eax + 090h]
fstp dword ptr [eax + 090h]
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
mov eax, dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE]
add esp, 8
xor esi, esi
test eax, eax
jle short loc_553cca
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_553cb0:
mov ecx, dword ptr [esi*4 + _ZN9CRenderer18ms_aVisibleLodPtrsE]
push ecx
call near ptr _ZN9CRenderer16RenderOneNonRoadEP7CEntity
mov eax, dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE]
add esp, 4
inc esi
cmp esi, eax
jl short loc_553cb0
loc_553cca:
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
fld dword ptr [esp + 0Ch]
mov eax, dword ptr ds:[Camera]
fstp dword ptr [eax + 090h]
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 8
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
