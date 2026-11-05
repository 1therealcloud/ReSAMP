.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _Z16FindPlayerWantedi:near
extern _Z17FindPlayerVehicleib:near
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_858a10:byte
extern unk_858ca4:byte
extern unk_858ca8:byte
public sub_41d3d0
public loc_41d3fc
public loc_41d461
public loc_41d47e
public loc_41d48a
public loc_41d4a3
public loc_41d4c0
public loc_41d4e3
public loc_41d545
public loc_41d55f
public loc_41d575
public loc_41d58f
public loc_41d596
public loc_41d5f1
public loc_41d647
public loc_41d64d
.text segment byte public use32 'CODE'
sub_41d3d0:
sub esp, 010h
push esi
push edi
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
mov esi, dword ptr [esp + 020h]
add esp, 4
cmp ecx, 1
jne near ptr loc_41d4c0
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_41d3fc
lea edi, [esi + 4]
loc_41d3fc:
lea eax, [esp + 0Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [edi]
fsub dword ptr [eax]
push 0
fld dword ptr [edi + 4]
push -1
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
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
fstp dword ptr [esp + 018h]
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [esp + 018h]
add esp, 010h
test eax, eax
je short loc_41d48a
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp short loc_41d461
mov byte ptr [esi + 03D0h], 0Fh
jmp near ptr loc_41d596
loc_41d461:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_41d47e
mov byte ptr [esi + 03D0h], 016h
jmp near ptr loc_41d596
loc_41d47e:
mov byte ptr [esi + 03D0h], 019h
jmp near ptr loc_41d596
loc_41d48a:
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_41d4a3
mov byte ptr [esi + 03D0h], 5
jmp near ptr loc_41d596
loc_41d4a3:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp short loc_41d47e
mov byte ptr [esi + 03D0h], 0Dh
jmp near ptr loc_41d596
loc_41d4c0:
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
cmp ecx, 2
jne near ptr loc_41d596
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_41d4e3
lea edi, [esi + 4]
loc_41d4e3:
lea ecx, [esp + 0Ch]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [edi]
fsub dword ptr [eax]
push 0
fld dword ptr [edi + 4]
push -1
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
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
fstp dword ptr [esp + 018h]
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [esp + 018h]
add esp, 010h
test eax, eax
je short loc_41d55f
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp short loc_41d545
mov byte ptr [esi + 03D0h], 01Bh
jmp short loc_41d596
loc_41d545:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_41d58f
mov byte ptr [esi + 03D0h], 01Eh
jmp short loc_41d596
loc_41d55f:
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_41d575
mov byte ptr [esi + 03D0h], 5
jmp short loc_41d596
loc_41d575:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp short loc_41d58f
mov byte ptr [esi + 03D0h], 012h
jmp short loc_41d596
loc_41d58f:
mov byte ptr [esi + 03D0h], 022h
loc_41d596:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr loc_41d64d
push -1
call near ptr _Z13FindPlayerPedi
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
add eax, 044h
fld dword ptr [eax]
add esp, 4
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
fcomp dword ptr ds:[unk_858ca8]
fnstsw ax
test ah, 5
jp short loc_41d64d
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_41d5f1
lea edi, [esi + 4]
loc_41d5f1:
lea edx, [esp + 0Ch]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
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
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 5
jp short loc_41d64d
mov al, byte ptr [esi + 03D0h]
cmp al, 0Ah
movzx eax, al
jb short loc_41d647
mov eax, 0Ah
loc_41d647:
mov byte ptr [esi + 03D0h], al
loc_41d64d:
pop edi
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
