.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CShadows17StoreStaticShadowEjhP9RwTextureP7CVectorffffshhhfffbf:near
extern _ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb:near
extern __ftol2:near
extern fOne:byte
extern unk_858ee8:byte
extern unk_859008:byte
extern unk_872740:byte
extern unk_872744:byte
extern unk_872748:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f104:byte
extern unk_b6f108:byte
extern unk_b6f1a8:byte
public _ZN8CShadows19StoreCarLightShadowEP8CVehicleiP9RwTextureP7CVectorffffhhhf
public loc_70c515
public loc_70c57a
public loc_70c57c
public loc_70c597
public loc_70c5a6
public loc_70c5ad
public loc_70c5d8
public loc_70c653
public loc_70c6f4
public loc_70c74a
.text segment byte public use32 'CODE'
_ZN8CShadows19StoreCarLightShadowEP8CVehicleiP9RwTextureP7CVectorffffhhhf:
mov ecx, dword ptr ds:[unk_b6f03c]
sub esp, 0Ch
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_70c515
mov eax, offset unk_b6f02c
loc_70c515:
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov edi, dword ptr [esp + 020h]
fld dword ptr [edi + 4]
mov dword ptr [esp + 8], edx
fsub dword ptr [esp + 8]
movzx edx, byte ptr ds:[unk_b6f081]
fld dword ptr [edi]
imul edx, edx, 0238h
fsub dword ptr [esp + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
mov dword ptr [esp + 0Ch], eax
mov ax, word ptr [edx + unk_b6f1a8]
db 066h,03Dh,01h,00h ; cmp ax, 1
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
je short loc_70c57a
db 066h,03Dh,025h,00h ; cmp ax, 0x25
je short loc_70c57a
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne short loc_70c57a
xor dl, dl
jmp short loc_70c57c
loc_70c57a:
mov dl, 1
loc_70c57c:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_872748]
fnstsw ax
test ah, 5
jnp short loc_70c597
test dl, dl
je near ptr loc_70c74a
jmp short loc_70c5d8
loc_70c597:
test dl, dl
jne short loc_70c5d8
test ecx, ecx
je short loc_70c5a6
lea eax, [ecx + 030h]
mov ecx, eax
jmp short loc_70c5ad
loc_70c5a6:
mov eax, offset unk_b6f02c
mov ecx, eax
loc_70c5ad:
fld dword ptr [edi + 4]
fsub dword ptr [ecx + 4]
fmul dword ptr ds:[unk_b6f108]
fld dword ptr [edi]
fsub dword ptr [eax]
fmul dword ptr ds:[unk_b6f104]
faddp st(1), st(0)
fld dword ptr [esp + 040h]
fchs
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_70c74a
loc_70c5d8:
fld dword ptr [esp + 020h]
fsqrt
fst dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_872744]
fnstsw ax
test ah, 5
jnp short loc_70c653
test dl, dl
jne short loc_70c653
fld dword ptr [esp + 020h]
movzx eax, byte ptr [esp + 034h]
fsub dword ptr ds:[unk_859008]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_872740]
fsubr dword ptr ds:[fOne]
fild dword ptr [esp + 020h]
fmul st(0), st(1)
call near ptr __ftol2
movzx ecx, byte ptr [esp + 038h]
mov dword ptr [esp + 020h], ecx
mov byte ptr [esp + 034h], al
fild dword ptr [esp + 020h]
fmul st(0), st(1)
call near ptr __ftol2
movzx edx, byte ptr [esp + 03Ch]
mov dword ptr [esp + 020h], edx
mov byte ptr [esp + 038h], al
fild dword ptr [esp + 020h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov byte ptr [esp + 03Ch], al
loc_70c653:
push esi
mov esi, dword ptr [esp + 018h]
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
je short loc_70c6f4
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_70c6f4
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
push 03ECCCCCDh
push 0
push 0
push 03F800000h
push 040C00000h
push eax
mov eax, dword ptr [esp + 04Ch]
push ecx
mov ecx, dword ptr [esp + 04Ch]
push edx
mov edx, dword ptr [esp + 04Ch]
push 080h
push eax
mov eax, dword ptr [esp + 050h]
push ecx
mov ecx, dword ptr [esp + 04Ch]
push edx
mov edx, dword ptr [esp + 04Ch]
push eax
push edi
push ecx
add esi, edx
push 2
push esi
call near ptr _ZN8CShadows17StoreStaticShadowEjhP9RwTextureP7CVectorffffshhhfffbf
add esp, 044h
pop esi
pop edi
add esp, 0Ch
ret
loc_70c6f4:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 044h]
cmp esi, eax
sete al
push eax
mov eax, dword ptr [esp + 044h]
push 0
push 03F800000h
push 0
push 040C00000h
push ecx
mov ecx, dword ptr [esp + 054h]
push edx
mov edx, dword ptr [esp + 054h]
push eax
mov eax, dword ptr [esp + 054h]
push 080h
push ecx
mov ecx, dword ptr [esp + 058h]
push edx
mov edx, dword ptr [esp + 054h]
push eax
push ecx
push edi
push edx
push 2
call near ptr _ZN8CShadows23StoreShadowToBeRenderedEhP9RwTextureP7CVectorffffshhhfbfP15CRealTimeShadowb
add esp, 048h
pop esi
loc_70c74a:
pop edi
add esp, 0Ch
ret
db 090h
.text ends
end
