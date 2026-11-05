.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14Im2DRenderQuadfffffff:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_872670:byte
public _ZN13CShadowCamera10RasterBlurEP8RwRasteri
public loc_706183
public loc_7061d0
public loc_706224
public loc_70626d
public loc_7062fc
public loc_706307
public loc_706316
.text segment byte public use32 'CODE'
_ZN13CShadowCamera10RasterBlurEP8RwRasteri:
sub esp, 010h
push edi
mov edi, ecx
mov eax, dword ptr [edi]
test eax, eax
jne short loc_706183
pop edi
add esp, 010h
ret 8
loc_706183:
mov edx, dword ptr [esp + 018h]
fild dword ptr [edx + 0Ch]
mov ecx, dword ptr [eax + 060h]
push ebp
xor ebp, ebp
fstp dword ptr [esp + 0Ch]
mov dword ptr [esp + 8], ecx
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 080h]
mov eax, dword ptr [esp + 020h]
test eax, eax
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
jle near ptr loc_706316
push ebx
mov ebx, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 014h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7061d0:
mov eax, dword ptr [edi]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 060h], ecx
mov edx, dword ptr [edi]
push edx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je near ptr loc_70626d
test ebp, ebp
jne short loc_706224
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
add esp, 020h
loc_706224:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
fld dword ptr ds:[unk_872670]
fadd dword ptr ds:[unk_858b8c]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 4
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp]
push ebx
fld dword ptr [eax + 018h]
push ecx
fstp dword ptr [esp]
push esi
push esi
push 0
push 0
call near ptr _Z14Im2DRenderQuadfffffff
mov ecx, dword ptr [edi]
push ecx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 020h
loc_70626d:
mov edx, dword ptr [edi]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 060h], eax
mov ecx, dword ptr [edi]
push ecx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je near ptr loc_706307
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
fld dword ptr ds:[unk_872670]
fsub dword ptr ds:[unk_858b8c]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 4
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp]
push ebx
fld dword ptr [ecx + 018h]
push ecx
fstp dword ptr [esp]
push esi
push esi
push 0
push 0
call near ptr _Z14Im2DRenderQuadfffffff
mov edx, dword ptr [esp + 044h]
add esp, 01Ch
dec edx
cmp ebp, edx
jne short loc_7062fc
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
add esp, 018h
loc_7062fc:
mov eax, dword ptr [edi]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 4
loc_706307:
mov eax, dword ptr [esp + 028h]
inc ebp
cmp ebp, eax
jl near ptr loc_7061d0
pop esi
pop ebx
loc_706316:
mov ecx, dword ptr [edi]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 01Ch]
pop ebp
mov dword ptr [ecx + 060h], edx
pop edi
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
