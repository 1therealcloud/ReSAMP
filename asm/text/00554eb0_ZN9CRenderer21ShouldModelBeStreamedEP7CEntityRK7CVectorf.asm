.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern unk_b6f118:byte
public _ZN9CRenderer21ShouldModelBeStreamedEP7CEntityRK7CVectorf
public loc_554ed3
public loc_554f01
public loc_554f0d
public loc_554f10
public loc_554f76
public loc_554f7e
.text segment byte public use32 'CODE'
_ZN9CRenderer21ShouldModelBeStreamedEP7CEntityRK7CVectorf:
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov al, byte ptr [esi + 02Fh]
movzx ecx, al
cmp ecx, edx
je short loc_554ed3
cmp al, 0Dh
je short loc_554ed3
xor al, al
pop esi
add esp, 0Ch
ret
loc_554ed3:
movsx edx, word ptr [esi + 022h]
push edi
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 014h]
test eax, eax
je short loc_554f01
xor ecx, ecx
mov cl, byte ptr [eax + 1]
xor edx, edx
mov dl, byte ptr [eax]
push ecx
push edx
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
je short loc_554f76
loc_554f01:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_554f0d
add eax, 030h
jmp short loc_554f10
loc_554f0d:
lea eax, [esi + 4]
loc_554f10:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 8], ecx
fld dword ptr [esp + 8]
fsub dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
fld dword ptr [esp + 0Ch]
movsx ecx, word ptr [esi + 022h]
fsub dword ptr [eax + 4]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [edx + 014h]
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
fld dword ptr [eax + 024h]
fadd dword ptr [esp + 020h]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_554f7e
fstp st(0)
loc_554f76:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret
loc_554f7e:
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [edi + 018h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_554f76
pop edi
mov al, 1
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
