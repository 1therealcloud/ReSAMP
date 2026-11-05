.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern _ZN7CEntity16IsEntityOccludedEv:near
extern _ZN7CEntity9IsVisibleEv:near
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer24SetupMapEntityVisibilityEP7CEntityP14CBaseModelInfofb:near
extern sub_553710:near
extern unk_b745d0:byte
extern unk_b76874:byte
extern unk_b76878:byte
public _ZN9CRenderer26SetupBigBuildingVisibilityEP7CEntityRf
public loc_554685
public loc_5546cc
public loc_5546df
public loc_5546f0
public loc_554709
public loc_55473d
public loc_554742
public loc_55474e
public loc_554751
public loc_5547b7
public loc_5547df
public loc_5547e3
public loc_5547f1
public loc_5547fe
public loc_554829
public loc_554835
public loc_554837
.text segment byte public use32 'CODE'
_ZN9CRenderer26SetupBigBuildingVisibilityEP7CEntityRf:
sub esp, 010h
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
push esi
mov esi, dword ptr [esp + 018h]
movsx eax, word ptr [esi + 022h]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov al, byte ptr [esi + 02Fh]
movzx ecx, al
cmp ecx, edx
mov byte ptr [esp + 01Ch], 1
je short loc_554685
cmp al, 0Dh
je short loc_554685
pop edi
xor eax, eax
pop esi
add esp, 010h
ret
loc_554685:
mov edx, dword ptr [edi]
push ebx
push ebp
mov ecx, edi
call dword ptr [edx + 010h]
cmp al, 3
mov ecx, edi
jne short loc_554709
mov eax, dword ptr [edi]
call dword ptr [eax + 014h]
movsx ebp, word ptr [eax + 2]
xor ecx, ecx
mov cl, byte ptr [eax + 1]
xor edx, edx
mov dl, byte ptr [eax]
push ecx
push edx
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
jne short loc_5546f0
cmp ebp, -1
je short loc_5546df
mov eax, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_5546df
mov byte ptr [esp + 024h], 0
loc_5546cc:
mov ebp, dword ptr [esi + 030h]
test ebp, ebp
je short loc_554742
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_55473d
add eax, 030h
jmp short loc_554751
loc_5546df:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
pop ebp
pop ebx
pop edi
xor eax, eax
pop esi
add esp, 010h
ret
loc_5546f0:
cmp ebp, -1
je short loc_5546cc
mov eax, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_5546cc
mov byte ptr [edi + 0Ch], 0FFh
jmp short loc_5546cc
loc_554709:
mov edx, dword ptr [edi]
call dword ptr [edx + 010h]
cmp al, 6
jne short loc_5546cc
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
je near ptr loc_554835
mov ecx, esi
call near ptr _ZN7CEntity16IsEntityOccludedEv
test al, al
jne near ptr loc_554835
pop ebp
pop ebx
pop edi
mov eax, 1
pop esi
add esp, 010h
ret
loc_55473d:
lea eax, [ebp + 4]
jmp short loc_554751
loc_554742:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_55474e
add eax, 030h
jmp short loc_554751
loc_55474e:
lea eax, [esi + 4]
loc_554751:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
fsub dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], eax
fsub dword ptr ds:[unk_b76874]
mov ebx, dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_b76878]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fstp dword ptr [ebx]
mov al, byte ptr [esi + 035h]
test al, al
jle short loc_5547fe
test ebp, ebp
je short loc_5547b7
inc byte ptr [ebp + 035h]
loc_5547b7:
cmp byte ptr [esi + 034h], 1
jbe short loc_5547df
mov ecx, dword ptr ds:[unk_b745d0]
fld dword ptr [ebx]
mov dword ptr [ecx], esi
mov edx, dword ptr ds:[unk_b745d0]
fstp dword ptr [edx + 4]
mov eax, dword ptr ds:[unk_b745d0]
add eax, 8
mov dword ptr ds:[unk_b745d0], eax
jmp short loc_5547e3
loc_5547df:
mov byte ptr [esi + 035h], 0
loc_5547e3:
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_5547f1
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 01Ch]
loc_5547f1:
pop ebp
pop ebx
pop edi
mov eax, 3
pop esi
add esp, 010h
ret
loc_5547fe:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 010h]
push ecx
push edx
push edi
push esi
call near ptr _ZN9CRenderer24SetupMapEntityVisibilityEP7CEntityP14CBaseModelInfofb
add esp, 010h
cmp eax, 1
jne short loc_554837
cmp byte ptr [esi + 034h], al
jbe short loc_554837
test ebp, ebp
je short loc_554829
cmp byte ptr [edi + 0Ch], 0FFh
jne short loc_554829
inc byte ptr [ebp + 035h]
loc_554829:
mov eax, dword ptr [ebx]
push eax
push esi
call near ptr sub_553710
add esp, 8
loc_554835:
xor eax, eax
loc_554837:
pop ebp
pop ebx
pop edi
pop esi
add esp, 010h
ret
db 090h
.text ends
end
