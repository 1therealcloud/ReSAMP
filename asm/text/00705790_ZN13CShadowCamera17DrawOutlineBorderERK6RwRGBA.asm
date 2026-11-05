.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _im2DRenderIndexedPrimitive:near
extern fOne:byte
public _ZN13CShadowCamera17DrawOutlineBorderERK6RwRGBA
public loc_7058e5
.text segment byte public use32 'CODE'
_ZN13CShadowCamera17DrawOutlineBorderERK6RwRGBA:
sub esp, 080h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi]
mov esi, dword ptr [ecx + 060h]
fild dword ptr [esi + 0Ch]
xor edx, edx
push ecx
fsub dword ptr ds:[fOne]
fld dword ptr [eax + 018h]
mov eax, dword ptr [esp + 094h]
fld dword ptr [ecx + 080h]
mov dh, byte ptr [eax + 3]
fdivr dword ptr ds:[fOne]
movzx ebx, byte ptr [eax + 1]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dl, byte ptr [eax]
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 074h], 0
mov word ptr [esp + 016h], 1
mov word ptr [esp + 018h], 2
mov word ptr [esp + 01Ah], 3
shl edx, 8
or edx, ebx
movzx ebx, byte ptr [eax + 2]
shl edx, 8
mov eax, edx
or eax, ebx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 068h], eax
mov dword ptr [esp + 084h], eax
xor ebx, ebx
mov word ptr [esp + 014h], bx
mov word ptr [esp + 01Ch], bx
fst dword ptr [esp + 010h]
fld st(1)
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 080h], eax
fst dword ptr [esp + 02Ch]
fld st(2)
fstp dword ptr [esp + 03Ch]
fld st(1)
fstp dword ptr [esp + 044h]
fst dword ptr [esp + 048h]
fld st(2)
fstp dword ptr [esp + 058h]
fld st(2)
fstp dword ptr [esp + 05Ch]
fld st(1)
fstp dword ptr [esp + 060h]
fstp dword ptr [esp + 064h]
fxch st(1)
fstp dword ptr [esp + 078h]
fstp dword ptr [esp + 07Ch]
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_7058e5
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 1
call dword ptr [eax + 020h]
push 5
lea ecx, [esp + 02Ch]
push ecx
push 4
lea edx, [esp + 040h]
push edx
push 2
call near ptr _im2DRenderIndexedPrimitive
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr [edi]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 040h
loc_7058e5:
pop edi
mov eax, esi
pop esi
pop ebx
add esp, 080h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
