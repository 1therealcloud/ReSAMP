.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle6RenderEv:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern unk_96914b:byte
extern unk_c228a8:byte
extern unk_c278f8:byte
extern unk_c278fc:byte
extern unk_c27900:byte
extern unk_c27910:byte
extern unk_c27914:byte
extern unk_c27918:byte
extern unk_c2791c:byte
extern unk_c27920:byte
extern unk_c27924:byte
extern unk_c27934:byte
extern unk_c27938:byte
extern unk_c2793c:byte
extern unk_c27940:byte
extern unk_c27944:byte
extern unk_c27948:byte
extern unk_c27958:byte
extern unk_c2795c:byte
extern unk_c27960:byte
extern unk_c27964:byte
extern unk_c27968:byte
extern unk_c2796c:byte
extern unk_c2797c:byte
extern unk_c27980:byte
extern unk_c27984:byte
extern unk_c27988:byte
extern unk_c2798a:byte
extern unk_c2798c:byte
extern unk_c2798e:byte
extern unk_c27990:byte
extern unk_c27992:byte
public _ZN5CBoat6RenderEv
public loc_6f0234
public loc_6f02af
public loc_6f032c
public loc_6f03a9
public loc_6f0426
public loc_6f04a3
public loc_6f0520
public loc_6f059d
public loc_6f061a
public loc_6f0694
public loc_6f070c
public loc_6f07e9
public loc_6f0903
public loc_6f092c
public loc_6f0934
public loc_6f095c
.text segment byte public use32 'CODE'
_ZN5CBoat6RenderEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 040h
add eax, 0BB8h
push esi
mov esi, ecx
mov dword ptr [esi + 04D0h], eax
mov al, byte ptr ds:[unk_96914b]
test al, al
jne short loc_6f0234
call near ptr _ZN8CVehicle6RenderEv
loc_6f0234:
cmp word ptr [esi + 022h], 01CCh
db 0Fh,084h,0ECh,06h,00h,00h ; je 0x6f092c
or eax, 0FFFFFFFFh
mov dword ptr ds:[unk_c27910], eax
mov dword ptr ds:[unk_c27934], eax
mov dword ptr ds:[unk_c27958], eax
mov dword ptr ds:[unk_c2797c], eax
mov word ptr ds:[unk_c27988], 0
mov word ptr ds:[unk_c2798a], 2
mov word ptr ds:[unk_c2798c], 1
mov word ptr ds:[unk_c2798e], 1
mov word ptr ds:[unk_c27990], 2
mov word ptr ds:[unk_c27992], 3
movsx eax, word ptr [esi + 022h]
add eax, 0FFFFFE52h
cmp eax, 0A5h
db 0Fh,087h,08Bh,06h,00h,00h ; ja 0x6f092c
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6f095c]
dd offset loc_6f095c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6f0934]
dd offset loc_6f0934
loc_6f02af:
mov dword ptr ds:[unk_c278f8], 0BF933333h
mov dword ptr ds:[unk_c278fc], 040670A3Dh
mov dword ptr ds:[unk_c27900], 03F83D70Ah
mov dword ptr ds:[unk_c2791c], 03F933333h
mov dword ptr ds:[unk_c27920], 040670A3Dh
mov dword ptr ds:[unk_c27924], 03F83D70Ah
mov dword ptr ds:[unk_c27940], 0BF933333h
mov dword ptr ds:[unk_c27944], 03D75C28Fh
mov dword ptr ds:[unk_c27948], 03F83D70Ah
mov dword ptr ds:[unk_c27964], 03F933333h
mov dword ptr ds:[unk_c27968], 03D75C28Fh
mov dword ptr ds:[unk_c2796c], 03F83D70Ah
jmp near ptr loc_6f070c
loc_6f032c:
mov dword ptr ds:[unk_c27940], 0BFF33333h
mov dword ptr ds:[unk_c27944], 040351EB8h
mov dword ptr ds:[unk_c27948], 03F800000h
mov dword ptr ds:[unk_c27964], 03FF33333h
mov dword ptr ds:[unk_c27968], 040351EB8h
mov dword ptr ds:[unk_c2796c], 03F800000h
mov dword ptr ds:[unk_c278f8], 0BFD47AE1h
mov dword ptr ds:[unk_c278fc], 0C08F5C29h
mov dword ptr ds:[unk_c27900], 03F547AE1h
mov dword ptr ds:[unk_c2791c], 03FD47AE1h
mov dword ptr ds:[unk_c27920], 0C08F5C29h
mov dword ptr ds:[unk_c27924], 03F547AE1h
jmp near ptr loc_6f070c
loc_6f03a9:
mov dword ptr ds:[unk_c278f8], 0BFB9999Ah
mov dword ptr ds:[unk_c278fc], 03FF33333h
mov dword ptr ds:[unk_c27900], 03F75C28Fh
mov dword ptr ds:[unk_c2791c], 03FB9999Ah
mov dword ptr ds:[unk_c27920], 03FF33333h
mov dword ptr ds:[unk_c27924], 03F75C28Fh
mov dword ptr ds:[unk_c27940], 0BFB9999Ah
mov dword ptr ds:[unk_c27944], 0C0700000h
mov dword ptr ds:[unk_c27948], 03F75C28Fh
mov dword ptr ds:[unk_c27964], 03FB9999Ah
mov dword ptr ds:[unk_c27968], 0C0700000h
mov dword ptr ds:[unk_c2796c], 03F75C28Fh
jmp near ptr loc_6f070c
loc_6f0426:
mov dword ptr ds:[unk_c278f8], 0BF4C0831h
mov dword ptr ds:[unk_c278fc], 03FD20C4Ah
mov dword ptr ds:[unk_c27900], 03F12B021h
mov dword ptr ds:[unk_c2791c], 03F4C0831h
mov dword ptr ds:[unk_c27920], 03FD20C4Ah
mov dword ptr ds:[unk_c27924], 03F12B021h
mov dword ptr ds:[unk_c27940], 0BF5D70A4h
mov dword ptr ds:[unk_c27944], 0BFB8D4FEh
mov dword ptr ds:[unk_c27948], 03F024DD3h
mov dword ptr ds:[unk_c27964], 03F5D70A4h
mov dword ptr ds:[unk_c27968], 0BFB8D4FEh
mov dword ptr ds:[unk_c2796c], 03F024DD3h
jmp near ptr loc_6f070c
loc_6f04a3:
mov dword ptr ds:[unk_c278f8], 0BF29BA5Eh
mov dword ptr ds:[unk_c278fc], 0406428F6h
mov dword ptr ds:[unk_c27900], 03EC39581h
mov dword ptr ds:[unk_c2791c], 03F29BA5Eh
mov dword ptr ds:[unk_c27920], 0406428F6h
mov dword ptr ds:[unk_c27924], 03EC39581h
mov dword ptr ds:[unk_c27940], 0BF8B22D1h
mov dword ptr ds:[unk_c27944], 03F54BC6Ah
mov dword ptr ds:[unk_c27948], 03EC3126Fh
mov dword ptr ds:[unk_c27964], 03F8B22D1h
mov dword ptr ds:[unk_c27968], 03F54BC6Ah
mov dword ptr ds:[unk_c2796c], 03EC3126Fh
jmp near ptr loc_6f070c
loc_6f0520:
mov dword ptr ds:[unk_c278f8], 0BF9C6A7Fh
mov dword ptr ds:[unk_c278fc], 040004189h
mov dword ptr ds:[unk_c27900], 03FB45A1Dh
mov dword ptr ds:[unk_c2791c], 03F9C6A7Fh
mov dword ptr ds:[unk_c27920], 040004189h
mov dword ptr ds:[unk_c27924], 03FB45A1Dh
mov dword ptr ds:[unk_c27940], 0BF9EB852h
mov dword ptr ds:[unk_c27944], 0BFAEF9DBh
mov dword ptr ds:[unk_c27948], 03F589375h
mov dword ptr ds:[unk_c27964], 03F9EB852h
mov dword ptr ds:[unk_c27968], 0BFAEF9DBh
mov dword ptr ds:[unk_c2796c], 03F589375h
jmp near ptr loc_6f070c
loc_6f059d:
mov dword ptr ds:[unk_c278f8], 0BF9F7CEEh
mov dword ptr ds:[unk_c278fc], 0BFAFBE77h
mov dword ptr ds:[unk_c27900], 03F4978D5h
mov dword ptr ds:[unk_c2791c], 03F9F7CEEh
mov dword ptr ds:[unk_c27920], 0BFAFBE77h
mov dword ptr ds:[unk_c27924], 03F4978D5h
mov dword ptr ds:[unk_c27940], 0BF82F1AAh
mov dword ptr ds:[unk_c27944], 0C0AA4DD3h
mov dword ptr ds:[unk_c27948], 03F4978D5h
mov dword ptr ds:[unk_c27964], 03F82F1AAh
mov dword ptr ds:[unk_c27968], 0C0AA4DD3h
mov dword ptr ds:[unk_c2796c], 03F4978D5h
jmp near ptr loc_6f070c
loc_6f061a:
mov dword ptr ds:[unk_c278f8], 0BFF16873h
mov dword ptr ds:[unk_c278fc], 0C016353Fh
mov dword ptr ds:[unk_c27900], 03F4978D5h
mov dword ptr ds:[unk_c2791c], 03FF16873h
mov dword ptr ds:[unk_c27920], 0C016353Fh
mov dword ptr ds:[unk_c27924], 03F4978D5h
mov dword ptr ds:[unk_c27940], 0BFF16873h
mov dword ptr ds:[unk_c27944], 0C09570A4h
mov dword ptr ds:[unk_c27948], 03F578D50h
mov dword ptr ds:[unk_c27964], 03FF16873h
mov dword ptr ds:[unk_c27968], 0C09570A4h
mov dword ptr ds:[unk_c2796c], 03F578D50h
jmp short loc_6f070c
loc_6f0694:
mov dword ptr ds:[unk_c278f8], 0BF800000h
mov dword ptr ds:[unk_c278fc], 040200000h
mov dword ptr ds:[unk_c27900], 03E99999Ah
mov dword ptr ds:[unk_c2791c], 03F800000h
mov dword ptr ds:[unk_c27920], 040200000h
mov dword ptr ds:[unk_c27924], 03E99999Ah
mov dword ptr ds:[unk_c27940], 0BF800000h
mov dword ptr ds:[unk_c27944], 0C0ACCCCDh
mov dword ptr ds:[unk_c27948], 03E99999Ah
mov dword ptr ds:[unk_c27964], 03F800000h
mov dword ptr ds:[unk_c27968], 0C0ACCCCDh
mov dword ptr ds:[unk_c2796c], 03E99999Ah
loc_6f070c:
mov edx, dword ptr ds:[unk_c228a8]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
mov dword ptr ds:[unk_c27914], 0
mov dword ptr ds:[unk_c27918], 0
mov dword ptr ds:[unk_c27938], 03F800000h
mov dword ptr ds:[unk_c2793c], 0
mov dword ptr ds:[unk_c2795c], 0
mov dword ptr ds:[unk_c27960], 03F800000h
mov dword ptr ds:[unk_c27980], 03F800000h
mov dword ptr ds:[unk_c27984], 03F800000h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [ecx + 020h]
mov al, byte ptr ds:[unk_96914b]
add esp, 028h
test al, al
jne short loc_6f07e9
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 4]
push edx
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
push 1
lea eax, [esp + 8]
push eax
push 4
push offset unk_c278f8
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6f07e9
push 6
push offset unk_c27988
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_6f07e9:
cmp word ptr [esi + 022h], 01D8h
jne near ptr loc_6f0903
mov al, byte ptr ds:[unk_96914b]
test al, al
mov dword ptr ds:[unk_c278f8], 0BF8B22D1h
mov dword ptr ds:[unk_c278fc], 03F54BC6Ah
mov dword ptr ds:[unk_c27900], 03EC3126Fh
mov dword ptr ds:[unk_c2791c], 03F8B22D1h
mov dword ptr ds:[unk_c27920], 03F54BC6Ah
mov dword ptr ds:[unk_c27924], 03EC3126Fh
mov dword ptr ds:[unk_c27940], 0BF8C6A7Fh
mov dword ptr ds:[unk_c27944], 0C03E872Bh
mov dword ptr ds:[unk_c27948], 03EC3126Fh
mov dword ptr ds:[unk_c27964], 03F8C6A7Fh
mov dword ptr ds:[unk_c27968], 0C03E872Bh
mov dword ptr ds:[unk_c2796c], 03EC3126Fh
mov dword ptr ds:[unk_c27914], 0
mov dword ptr ds:[unk_c27918], 0
mov dword ptr ds:[unk_c27938], 03F800000h
mov dword ptr ds:[unk_c2793c], 0
mov dword ptr ds:[unk_c2795c], 0
mov dword ptr ds:[unk_c27960], 03F800000h
mov dword ptr ds:[unk_c27980], 03F800000h
mov dword ptr ds:[unk_c27984], 03F800000h
jne short loc_6f0903
lea ecx, [esp + 4]
push ecx
mov ecx, dword ptr [esi + 014h]
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
push 1
lea edx, [esp + 8]
push edx
push 4
push offset unk_c278f8
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6f0903
push 6
push offset unk_c27988
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_6f0903:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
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
loc_6f092c:
pop esi
add esp, 040h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6f0934:
dd offset loc_6f03a9
dd offset loc_6f0520
dd offset loc_6f02af
dd offset loc_6f032c
dd offset loc_6f061a
dd offset loc_6f04a3
dd offset loc_6f0426
dd offset loc_6f059d
dd offset loc_6f0694
dd offset loc_6f092c
loc_6f095c:
db 00h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 01h,09h,09h,09h,09h,09h,02h,03h,04h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,05h,06h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,07h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,08h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
