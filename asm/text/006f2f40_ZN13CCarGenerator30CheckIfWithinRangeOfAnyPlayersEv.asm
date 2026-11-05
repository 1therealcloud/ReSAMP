.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern TheCamera:byte
extern _Z15FindPlayerSpeedi:near
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10COcclusion18IsPositionOccludedE7CVectorf:near
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858970:byte
extern unk_858b40:byte
extern unk_858c48:byte
extern unk_858f4c:byte
extern unk_85a5bc:byte
extern unk_b6f11c:byte
public _ZN13CCarGenerator30CheckIfWithinRangeOfAnyPlayersEv
public loc_6f30b5
public loc_6f30e4
public loc_6f30ec
public loc_6f312a
public loc_6f313b
public loc_6f3155
public loc_6f317f
public loc_6f3187
public loc_6f3189
.text segment byte public use32 'CODE'
_ZN13CCarGenerator30CheckIfWithinRangeOfAnyPlayersEv:
sub esp, 024h
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push ebx
push esi
push eax
mov esi, ecx
call near ptr _Z23FindPlayerCentreOfWorldi
movsx ecx, word ptr [esi + 4]
movsx edx, word ptr [esi + 6]
mov dword ptr [esp + 020h], ecx
movsx ecx, word ptr [esi + 8]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
add esp, 4
fmul dword ptr ds:[unk_858c48]
xor bl, bl
fstp dword ptr [esp + 014h]
fld dword ptr [eax]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 01Ch]
fabs
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
je near ptr loc_6f30e4
fld dword ptr [esp + 0Ch]
mov ax, word ptr [esi]
test ax, ax
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 8]
jle near ptr loc_6f30b5
movsx edx, ax
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [eax + 03Ch], 5
jne near ptr loc_6f30b5
fld dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[unk_85a5bc]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne near ptr loc_6f30b5
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], ecx
push 0
lea ecx, [esp + 024h]
push ecx
mov ecx, offset TheCamera
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], eax
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_6f30b5
movsx edx, word ptr [esi + 4]
movsx eax, word ptr [esi + 6]
movsx ecx, word ptr [esi + 8]
mov dword ptr [esp + 01Ch], edx
push 0
sub esp, 0Ch
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], eax
mov edx, esp
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [edx], eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
fild dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 8], eax
call near ptr _ZN10COcclusion18IsPositionOccludedE7CVectorf
add esp, 010h
test al, al
jne short loc_6f30b5
mov bl, 1
loc_6f30b5:
fld dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[unk_858970]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jnp short loc_6f30ec
test bl, bl
jne short loc_6f30ec
mov al, byte ptr [esi + 0Dh]
test al, 1
je short loc_6f30e4
and al, 0FEh
mov byte ptr [esi + 0Dh], al
loc_6f30e4:
xor al, al
pop esi
pop ebx
add esp, 024h
ret
loc_6f30ec:
mov al, byte ptr ds:[_ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE]
test al, al
jne near ptr loc_6f317f
mov dl, byte ptr [esi + 0Dh]
test dl, 1
jne short loc_6f30e4
movsx ecx, word ptr [esi + 8]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 1
jne short loc_6f312a
test ecx, ecx
je short loc_6f3187
loc_6f312a:
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 5
jp short loc_6f313b
test ecx, ecx
jne short loc_6f3189
loc_6f313b:
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_6f3155
test dl, 2
je short loc_6f30e4
loc_6f3155:
push -1
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
add esp, 4
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_6f30e4
loc_6f317f:
mov al, 1
pop esi
pop ebx
add esp, 024h
ret
loc_6f3187:
fstp st(0)
loc_6f3189:
pop esi
xor al, al
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
