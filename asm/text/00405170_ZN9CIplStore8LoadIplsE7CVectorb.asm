.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore8ms_pPoolE:byte
extern sub_404690:near
extern sub_404700:near
extern sub_5529f0:near
extern unk_858a10:byte
extern unk_858a14:byte
extern unk_8e3ef8:byte
extern unk_8e3fa8:byte
extern unk_8e3fd0:byte
extern unk_a90854:byte
public _ZN9CIplStore8LoadIplsE7CVectorb
public loc_4051e2
public loc_40520b
public loc_405213
public loc_40523f
public loc_405250
public loc_4052ac
public loc_4052ef
public loc_405311
public loc_405315
public loc_405318
public loc_405346
public loc_405360
public loc_40539d
public loc_4053a3
public loc_4053c1
public loc_4053df
.text segment byte public use32 'CODE'
_ZN9CIplStore8LoadIplsE7CVectorb:
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
sub esp, 0Ch
test al, al
jne near ptr loc_4053df
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_405213
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_405213
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_405213
add eax, 044h
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[unk_858a14]
mov dword ptr [esp + 8], eax
fld dword ptr ds:[unk_858a10]
mov dword ptr [esp + 4], edx
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4051e2
fstp st(0)
fld dword ptr ds:[unk_858a10]
loc_4051e2:
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858a14]
fld dword ptr ds:[unk_858a10]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_40520b
fstp st(0)
fld dword ptr ds:[unk_858a10]
loc_40520b:
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_405213:
lea ecx, [esp + 010h]
push -1
push ecx
call near ptr sub_404700
mov al, byte ptr ds:[unk_8e3fa8]
add esp, 8
test al, al
je short loc_40523f
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
push edx
push offset unk_8e3fd0
call near ptr sub_404700
add esp, 8
loc_40523f:
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
xor esi, esi
loc_405250:
mov al, byte ptr [esi + _ZN11CTheScripts14MissionCleanUpE]
cmp al, 1
jne short loc_4052ac
mov ecx, dword ptr [esi + unk_a90854]
mov ebp, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + ebp*1], cl
jne near ptr loc_405346
mov ebp, dword ptr [edx]
imul eax, eax, 0A18h
add eax, ebp
test eax, eax
je near ptr loc_405346
mov ecx, dword ptr [eax + 0FCh]
test ecx, ecx
jne near ptr loc_405346
mov cl, byte ptr [eax + 036h]
shr cl, 3
cmp cl, 3
je short loc_4052ef
cmp cl, 2
je short loc_4052ef
cmp cl, 4
jne near ptr loc_405346
jmp short loc_4052ef
loc_4052ac:
cmp al, 2
jne near ptr loc_405346
mov ecx, dword ptr [esi + unk_a90854]
mov ebp, dword ptr [edi + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + ebp*1], cl
jne short loc_405311
mov ecx, dword ptr [edi]
imul eax, eax, 07C4h
add eax, ecx
test eax, eax
je short loc_405346
mov ecx, dword ptr [eax + 0FCh]
test ecx, ecx
jne short loc_405346
mov ecx, dword ptr [eax + 0530h]
cmp ecx, 036h
je short loc_405346
cmp ecx, 037h
je short loc_405346
loc_4052ef:
test eax, eax
je short loc_405346
mov ecx, dword ptr [eax + 040h]
test ch, 060h
jne short loc_405346
movzx ecx, byte ptr [eax + 02Fh]
mov dword ptr ds:[unk_8e3ef8], ecx
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_405315
lea eax, [ecx + 030h]
jmp short loc_405318
loc_405311:
xor eax, eax
jmp short loc_4052ef
loc_405315:
add eax, 4
loc_405318:
mov edx, dword ptr [eax]
push offset sub_404690
lea ecx, [esp + 010h]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 4]
push ecx
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
mov dword ptr [esp + 018h], eax
call near ptr sub_5529f0
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_405346:
add esi, 8
cmp esi, 0258h
jl near ptr loc_405250
mov edi, 1
mov ebp, 034h
nop
loc_405360:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [eax + 4]
cmp byte ptr [edi + edx*1], 0
js short loc_4053c1
mov eax, dword ptr [eax]
lea esi, [eax + ebp*1]
test esi, esi
je short loc_4053c1
mov al, byte ptr [esi + 02Fh]
test al, al
jne short loc_4053c1
mov al, byte ptr [esi + 02Eh]
test al, al
mov al, byte ptr [esi + 02Dh]
je short loc_4053a3
test al, al
jne short loc_40539d
lea ecx, [edi + 062A7h]
push 018h
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_40539d:
mov byte ptr [esi + 02Eh], 0
jmp short loc_4053c1
loc_4053a3:
test al, al
je short loc_4053c1
lea edx, [edi + 062A7h]
push edx
call near ptr _ZN10CStreaming11RemoveModelEi
mov al, byte ptr [esi + 030h]
add esp, 4
test al, al
je short loc_4053c1
mov byte ptr [esi + 02Fh], 1
loc_4053c1:
add ebp, 034h
inc edi
cmp ebp, 03400h
jl short loc_405360
mov al, byte ptr [esp + 028h]
test al, al
pop edi
pop esi
pop ebp
jne short loc_4053df
mov byte ptr ds:[unk_8e3fa8], 0
loc_4053df:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
