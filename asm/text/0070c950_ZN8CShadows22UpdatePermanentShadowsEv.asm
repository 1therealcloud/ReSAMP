.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CShadows17StoreStaticShadowEjhP9RwTextureP7CVectorffffshhhfffbf:near
extern _ZN8CShadows17aPermanentShadowsE:byte
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern gFireManager:byte
extern unk_858b3c:byte
extern unk_858c54:byte
extern unk_c4ac34:byte
extern unk_c4ac38:byte
extern unk_c4ac54:byte
extern unk_c4ac58:byte
extern unk_c4ac62:byte
extern unk_c4b6d8:byte
extern unk_c4b6e2:byte
public _ZN8CShadows22UpdatePermanentShadowsEv
public loc_70c960
public loc_70c9b9
public loc_70c9cd
public loc_70c9e2
public loc_70ca4e
public loc_70ca7d
public loc_70ca81
public loc_70cab0
public loc_70cae7
public loc_70caf1
public loc_70cb37
public loc_70cb39
public loc_70cbb1
public loc_70cbbb
public loc_70cc28
public loc_70cc81
public loc_70cc95
public loc_70cc9d
public loc_70cca7
.text segment byte public use32 'CODE'
_ZN8CShadows22UpdatePermanentShadowsEv:
sub esp, 8
push ebx
push ebp
push esi
push edi
mov esi, offset unk_c4ac58
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_70c960:
mov bl, byte ptr [esi + 0Ah]
test bl, bl
je near ptr loc_70ca81
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esi - 4]
mov ecx, dword ptr [esi]
sub eax, edi
cmp eax, ecx
jae near ptr loc_70ca7d
lea edx, [ecx + ecx*2]
shr edx, 2
cmp eax, edx
jae short loc_70c9b9
mov eax, dword ptr [esi - 0Ch]
push 0
push 0
xor ecx, ecx
mov cl, byte ptr [esi + 0Dh]
push 042200000h
push 03F800000h
push eax
xor edx, edx
mov dl, byte ptr [esi + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 0Bh]
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 8]
push edx
push eax
push ecx
jmp near ptr loc_70ca4e
loc_70c9b9:
sub eax, edx
test eax, eax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
jge short loc_70c9cd
fadd dword ptr ds:[unk_858c54]
loc_70c9cd:
shr ecx, 2
test ecx, ecx
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
jge short loc_70c9e2
fadd dword ptr ds:[unk_858c54]
loc_70c9e2:
fdivp st(1), st(0)
movzx ecx, byte ptr [esi + 0Dh]
mov eax, dword ptr [esi - 0Ch]
push 0
mov dword ptr [esp + 014h], ecx
push 0
push 042200000h
push 03F800000h
push eax
fsubr dword ptr ds:[fOne]
fild dword ptr [esp + 024h]
fmul st(0), st(1)
call near ptr __ftol2
movzx edx, byte ptr [esi + 0Ch]
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
push eax
fmul st(0), st(1)
call near ptr __ftol2
push eax
movzx eax, byte ptr [esi + 0Bh]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul st(0), st(1)
call near ptr __ftol2
movsx ecx, word ptr [esi + 8]
mov dword ptr [esp + 02Ch], ecx
fild dword ptr [esp + 02Ch]
push eax
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
push eax
loc_70ca4e:
mov edx, dword ptr [esi - 010h]
mov eax, dword ptr [esi - 014h]
mov ecx, dword ptr [esi - 018h]
push edx
mov edx, dword ptr [esi - 01Ch]
push eax
push ecx
mov ecx, dword ptr [esi + 4]
push edx
lea eax, [esi - 028h]
push eax
push ecx
lea edx, [esi - 028h]
push ebx
push edx
call near ptr _ZN8CShadows17StoreStaticShadowEjhP9RwTextureP7CVectorffffshhhfffbf
add esp, 044h
test al, al
jne short loc_70ca81
cmp byte ptr [esi + 0Ah], 8
je short loc_70ca81
loc_70ca7d:
mov byte ptr [esi + 0Ah], 0
loc_70ca81:
add esi, 038h
cmp esi, offset unk_c4b6d8
jl near ptr loc_70c960
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 3
jne near ptr loc_70cca7
xor edi, edi
mov ebx, 07D0h
jmp short loc_70cab0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_70cab0:
cmp byte ptr [edi + unk_c4ac62], 5
jne near ptr loc_70cc81
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
or esi, 0FFFFFFFFh
mov byte ptr [edi + unk_c4ac62], 6
mov dword ptr [edi + unk_c4ac54], eax
mov dword ptr [edi + unk_c4ac58], ebx
mov dword ptr [esp + 010h], 040400000h
xor edx, edx
mov ecx, offset unk_c4ac62
loc_70cae7:
mov al, byte ptr [ecx]
cmp al, 4
je short loc_70caf1
cmp al, 8
jne short loc_70cb39
loc_70caf1:
fld dword ptr [edi + _ZN8CShadows17aPermanentShadowsE]
fsub dword ptr [ecx - 032h]
fld dword ptr [edi + unk_c4ac34]
fsub dword ptr [ecx - 02Eh]
fld dword ptr [edi + unk_c4ac38]
fsub dword ptr [ecx - 02Ah]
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
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_70cb37
fstp dword ptr [esp + 010h]
mov esi, edx
jmp short loc_70cb39
loc_70cb37:
fstp st(0)
loc_70cb39:
add ecx, 038h
inc edx
cmp ecx, offset unk_c4b6e2
jl short loc_70cae7
test esi, esi
jl near ptr loc_70cc81
push 1
imul esi, esi, 038h
push 0
push ebx
push 0
push 0
push 03FE66666h
lea ebp, [esi + _ZN8CShadows17aPermanentShadowsE]
sub esp, 0Ch
mov ecx, ebp
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov ecx, offset gFireManager
mov byte ptr [esi + unk_c4ac62], 7
call near ptr _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah
mov ecx, offset unk_c4ac62
fld dword ptr [ebp]
fsub dword ptr [edi + _ZN8CShadows17aPermanentShadowsE]
fld dword ptr [esi + unk_c4ac34]
or esi, 0FFFFFFFFh
fsub dword ptr [edi + unk_c4ac34]
xor edx, edx
fld dword ptr ds:[unk_858b3c]
loc_70cbb1:
mov al, byte ptr [ecx]
cmp al, 4
je short loc_70cbbb
cmp al, 8
jne short loc_70cc28
loc_70cbbb:
fld dword ptr [edi + _ZN8CShadows17aPermanentShadowsE]
fsub dword ptr [ecx - 032h]
fld dword ptr [edi + unk_c4ac34]
fsub dword ptr [ecx - 02Eh]
fld dword ptr [edi + unk_c4ac38]
fsub dword ptr [ecx - 02Ah]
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
fst dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_70cc28
fld dword ptr [ecx - 02Eh]
fsub dword ptr [edi + unk_c4ac34]
fmul st(0), st(2)
fld dword ptr [ecx - 032h]
fsub dword ptr [edi + _ZN8CShadows17aPermanentShadowsE]
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_70cc28
fstp st(0)
mov esi, edx
fld dword ptr [esp + 014h]
loc_70cc28:
add ecx, 038h
inc edx
cmp ecx, offset unk_c4b6e2
jl near ptr loc_70cbb1
test esi, esi
fstp st(0)
fstp st(0)
fstp st(0)
jl short loc_70cc81
push 1
push 0
mov eax, esi
imul eax, eax, 038h
push ebx
push 0
push 0
lea edx, [eax + _ZN8CShadows17aPermanentShadowsE]
mov ecx, dword ptr [edx]
push 03FE66666h
mov byte ptr [eax + unk_c4ac62], 7
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, offset gFireManager
mov dword ptr [eax + 8], edx
call near ptr _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah
loc_70cc81:
add edi, 038h
cmp edi, 0A80h
jl near ptr loc_70cab0
mov eax, offset unk_c4ac62
loc_70cc95:
cmp byte ptr [eax], 7
jne short loc_70cc9d
mov byte ptr [eax], 5
loc_70cc9d:
add eax, 038h
cmp eax, offset unk_c4b6e2
jl short loc_70cc95
loc_70cca7:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h
.text ends
end
