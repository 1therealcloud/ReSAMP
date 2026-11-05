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
extern unk_858bf4:byte
extern unk_858fb4:byte
extern unk_a9af2c:byte
public _ZN17FxInterpInfo255_c4LoadEi
public loc_5c1d50
public loc_5c1e2f
public loc_5c1e60
public loc_5c1f2a
public loc_5c1f39
.text segment byte public use32 'CODE'
_ZN17FxInterpInfo255_c4LoadEi:
sub esp, 0188h
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 6]
xor ebp, ebp
test al, al
jle near ptr loc_5c1f39
push ebx
push edi
mov edi, dword ptr [esp + 019Ch]
loc_5c1d50:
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
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 058h]
push edx
lea eax, [esp + 0DCh]
push offset aSD_0
push eax
call near ptr sscanf
mov cl, byte ptr [esp + 060h]
add esp, 04Ch
push 0100h
lea edx, [esp + 09Ch]
push edx
push edi
mov byte ptr [esi + 4], cl
call near ptr _Z8ReadLineiPci
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 0ACh]
push offset aSD_0
push edx
call near ptr sscanf
mov al, byte ptr [esp + 030h]
add esp, 01Ch
test ebp, ebp
mov byte ptr [esi + 5], al
jne short loc_5c1e2f
movsx eax, al
push 2
shl eax, 1
push eax
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [esi + 8], eax
loc_5c1e2f:
movsx ecx, byte ptr [esi + 5]
shl ecx, 1
push 2
push ecx
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [edx + ebp*4], eax
mov al, byte ptr [esi + 5]
xor ebx, ebx
test al, al
jle near ptr loc_5c1f2a
jmp short loc_5c1e60
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5c1e60:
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
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 0C4h]
push offset aSF
push eax
call near ptr sscanf
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858fb4]
call near ptr __ftol2
mov ecx, dword ptr [esi + 8]
push 0100h
lea edx, [esp + 0D0h]
push edx
push edi
mov word ptr [ecx + ebx*2], ax
call near ptr _Z8ReadLineiPci
add esp, 040h
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 0A0h]
push offset aSF
push edx
call near ptr sscanf
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858bf4]
add esp, 010h
call near ptr __ftol2
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + ebp*4]
mov word ptr [edx + ebx*2], ax
movsx eax, byte ptr [esi + 5]
inc ebx
cmp ebx, eax
jl near ptr loc_5c1e60
loc_5c1f2a:
movsx ecx, byte ptr [esi + 6]
inc ebp
cmp ebp, ecx
jl near ptr loc_5c1d50
pop edi
pop ebx
loc_5c1f39:
pop esi
pop ebp
add esp, 0188h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
