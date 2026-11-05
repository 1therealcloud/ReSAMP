.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8ReadLineiPci:near
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern __ftol2:near
extern aS:byte
extern aSD_0:byte
extern aSF:byte
extern sscanf:near
extern unk_858fb4:byte
extern unk_a9af2c:byte
public _ZN19FxInterpInfoFloat_c4LoadEi
public loc_5c1710
public loc_5c17ef
public loc_5c1820
public loc_5c18d6
public loc_5c18e5
.text segment byte public use32 'CODE'
_ZN19FxInterpInfoFloat_c4LoadEi:
sub esp, 0188h
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 6]
xor ebp, ebp
test al, al
jle near ptr loc_5c18e5
push ebx
push edi
mov edi, dword ptr [esp + 019Ch]
loc_5c1710:
push 0100h
lea eax, [esp + 09Ch]
push eax
push edi
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 0A8h]
push offset aS
push edx
call near ptr sscanf
push 0100h
lea eax, [esp + 0B4h]
push eax
push edi
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 0C0h]
push offset aS
push edx
call near ptr sscanf
push 0100h
lea eax, [esp + 0CCh]
push eax
push edi
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 058h]
push edx
lea eax, [esp + 0DCh]
push offset aSD_0
push eax
call near ptr sscanf
mov cl, byte ptr [esp + 05Ch]
add esp, 04Ch
push 0100h
lea edx, [esp + 09Ch]
push edx
push edi
mov byte ptr [esi + 4], cl
call near ptr _Z8ReadLineiPci
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 0ACh]
push offset aSD_0
push edx
call near ptr sscanf
mov al, byte ptr [esp + 02Ch]
add esp, 01Ch
test ebp, ebp
mov byte ptr [esi + 5], al
jne short loc_5c17ef
movsx eax, al
push 2
shl eax, 1
push eax
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esi + 8], eax
loc_5c17ef:
movsx ecx, byte ptr [esi + 5]
shl ecx, 2
push 4
push ecx
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [edx + ebp*4], eax
mov al, byte ptr [esi + 5]
xor ebx, ebx
test al, al
jle near ptr loc_5c18d6
jmp short loc_5c1820
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5c1820:
push 0100h
lea eax, [esp + 09Ch]
push eax
push edi
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 0A8h]
push offset aS
push edx
call near ptr sscanf
push 0100h
lea eax, [esp + 0B4h]
push eax
push edi
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 0C4h]
push offset aSF
push eax
call near ptr sscanf
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858fb4]
call near ptr __ftol2
mov ecx, dword ptr [esi + 8]
push 0100h
lea edx, [esp + 0D0h]
push edx
push edi
mov word ptr [ecx + ebx*2], ax
call near ptr _Z8ReadLineiPci
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + ebp*4]
add esp, 040h
lea edx, [ecx + ebx*4]
push edx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 0A0h]
push offset aSF
push ecx
call near ptr sscanf
movsx edx, byte ptr [esi + 5]
add esp, 010h
inc ebx
cmp ebx, edx
jl near ptr loc_5c1820
loc_5c18d6:
movsx eax, byte ptr [esi + 6]
inc ebp
cmp ebp, eax
jl near ptr loc_5c1710
pop edi
pop ebx
loc_5c18e5:
pop esi
pop ebp
add esp, 0188h
ret 4
.text ends
end
