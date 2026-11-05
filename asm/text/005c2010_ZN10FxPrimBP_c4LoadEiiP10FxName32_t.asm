.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8ReadLineiPci:near
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN15FxInfoManager_c4LoadEii:near
extern __ftol2:near
extern aS:byte
extern aSD_0:byte
extern aSFFFFFFFFFFFF:byte
extern aSS_1:byte
extern fOne:byte
extern fZero:byte
extern sscanf:near
extern unk_86b2c0:byte
extern unk_a9af2c:byte
public _ZN10FxPrimBP_c4LoadEiiP10FxName32_t
public loc_5c21d4
public loc_5c21f0
public loc_5c2281
public loc_5c2356
.text segment byte public use32 'CODE'
_ZN10FxPrimBP_c4LoadEiiP10FxName32_t:
sub esp, 01B4h
push ebx
push ebp
mov ebp, dword ptr [esp + 01C0h]
push esi
push edi
push 0100h
lea eax, [esp + 0C8h]
push eax
push ebp
mov edi, ecx
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 0D4h]
push offset aS
push edx
call near ptr sscanf
push 0100h
lea eax, [esp + 0E0h]
push eax
push ebp
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 0F0h]
push offset aSS_1
push eax
call near ptr sscanf
push 0100h
lea ecx, [esp + 0FCh]
push ecx
push ebp
call near ptr _Z8ReadLineiPci
add esp, 040h
lea edx, [esp + 040h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 074h]
push edx
lea eax, [esp + 0F8h]
push offset aSFFFFFFFFFFFF
push eax
call near ptr sscanf
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[fOne]
add esp, 03Ch
fnstsw ax
test ah, 044h
jp near ptr loc_5c21d4
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_5c21d4
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_5c21d4
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_5c21d4
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 044h
jp near ptr loc_5c21d4
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5c21d4
mov dword ptr [edi + 8], 0
jmp near ptr loc_5c2281
loc_5c21d4:
push 2
push 018h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [edi + 8], eax
mov esi, 6
lea ebx, [esp + 018h]
mov edi, edi
loc_5c21f0:
fld dword ptr [ebx - 4]
fmul dword ptr ds:[unk_86b2c0]
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov word ptr [esi + ecx*1 - 6], ax
fld dword ptr [ebx]
fmul dword ptr ds:[unk_86b2c0]
call near ptr __ftol2
mov edx, dword ptr [edi + 8]
mov word ptr [esi + edx*1 - 4], ax
fld dword ptr [ebx + 4]
fmul dword ptr ds:[unk_86b2c0]
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov word ptr [esi + ecx*1 - 2], ax
fld dword ptr [ebx + 8]
fmul dword ptr ds:[unk_86b2c0]
call near ptr __ftol2
mov edx, dword ptr [edi + 8]
mov word ptr [esi + edx*1], ax
fld dword ptr [ebx + 0Ch]
fmul dword ptr ds:[unk_86b2c0]
call near ptr __ftol2
mov ecx, dword ptr [edi + 8]
mov word ptr [esi + ecx*1 + 2], ax
fld dword ptr [ebx + 010h]
fmul dword ptr ds:[unk_86b2c0]
call near ptr __ftol2
mov edx, dword ptr [edi + 8]
mov word ptr [esi + edx*1 + 4], ax
add esi, 0Ch
add ebx, 018h
cmp esi, 01Eh
jl near ptr loc_5c21f0
loc_5c2281:
push 0100h
lea eax, [esp + 0C8h]
push eax
push ebp
call near ptr _Z8ReadLineiPci
mov esi, dword ptr [esp + 01DCh]
push esi
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 0D8h]
push offset aSS_1
push edx
call near ptr sscanf
mov ebx, dword ptr [esp + 01E8h]
add esp, 01Ch
cmp ebx, 065h
jle near ptr loc_5c2356
push 0100h
lea eax, [esp + 0C8h]
push eax
push ebp
call near ptr _Z8ReadLineiPci
lea ecx, [esi + 020h]
push ecx
lea edx, [esp + 054h]
push edx
lea eax, [esp + 0D8h]
push offset aSS_1
push eax
call near ptr sscanf
push 0100h
lea ecx, [esp + 0E4h]
push ecx
push ebp
call near ptr _Z8ReadLineiPci
lea edx, [esi + 040h]
push edx
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 0F4h]
push offset aSS_1
push ecx
call near ptr sscanf
push 0100h
lea edx, [esp + 0100h]
push edx
push ebp
call near ptr _Z8ReadLineiPci
add esp, 044h
add esi, 060h
push esi
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 0CCh]
push offset aSS_1
push ecx
call near ptr sscanf
add esp, 010h
loc_5c2356:
push 0100h
lea edx, [esp + 0C8h]
push edx
push ebp
call near ptr _Z8ReadLineiPci
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 0D8h]
push offset aSD_0
push edx
call near ptr sscanf
mov al, byte ptr [esp + 02Ch]
push 0100h
lea ecx, [esp + 0E4h]
push ecx
push ebp
mov byte ptr [edi + 7], al
call near ptr _Z8ReadLineiPci
lea edx, [esp + 038h]
push edx
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 0F4h]
push offset aSD_0
push ecx
call near ptr sscanf
mov dl, byte ptr [esp + 048h]
push 0100h
lea eax, [esp + 0100h]
push eax
push ebp
mov byte ptr [edi + 5], dl
call near ptr _Z8ReadLineiPci
add esp, 044h
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 048h]
push edx
lea eax, [esp + 0CCh]
push offset aSD_0
push eax
call near ptr sscanf
mov cl, byte ptr [esp + 020h]
add esp, 010h
push ebx
mov byte ptr [edi + 6], cl
push ebp
lea ecx, [edi + 02Ch]
call near ptr _ZN15FxInfoManager_c4LoadEii
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 01B4h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
