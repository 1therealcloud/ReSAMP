.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern sub_411e70:near
extern sub_4152c0:near
extern sub_419f00:near
extern unk_8a5b18:byte
extern unk_8a5b1c:byte
extern unk_9689d4:byte
extern unk_9689d8:byte
public sub_41a990
public loc_41a9c4
public loc_41aa75
public loc_41aaa3
public loc_41aadb
public loc_41aaf4
public loc_41ab04
public loc_41ab11
.text segment byte public use32 'CODE'
sub_41a990:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
and eax, 0Fh
shl eax, 4
and ecx, 0Fh
add eax, ecx
sub esp, 02Ch
push ebx
lea eax, [eax + eax*2]
lea eax, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edi
mov edi, dword ptr [eax]
xor bl, bl
test edi, edi
je near ptr loc_41ab11
push ebp
mov ebp, dword ptr [esp + 048h]
push esi
loc_41a9c4:
mov esi, dword ptr [edi]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
je near ptr loc_41ab04
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr ds:[_ZN6CWorld13pIgnoreEntityE]
cmp eax, esi
je near ptr loc_41ab04
push esi
push eax
call near ptr sub_4152c0
add esp, 8
test al, al
jne near ptr loc_41aaf4
cmp dword ptr ds:[unk_9689d8], esi
je near ptr loc_41aadb
mov eax, dword ptr [esp + 058h]
test eax, eax
je short loc_41aa75
fld dword ptr [eax]
fsub dword ptr [esi + 044h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 048h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 04Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_8a5b18]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp near ptr loc_41ab04
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
push 0FFh
push 0
push 0
lea eax, [esp + 01Ch]
push eax
mov ecx, esi
mov dword ptr [esp + 054h], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov ecx, dword ptr [esp + 050h]
jmp short loc_41aaa3
loc_41aa75:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
push 0FFh
push 0
push 0
lea eax, [esp + 028h]
push eax
mov ecx, esi
mov dword ptr [esp + 050h], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov ecx, dword ptr [esp + 04Ch]
loc_41aaa3:
push eax
push ecx
lea ecx, [esp + 03Ch]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea edx, [esp + 028h]
push edx
push ebp
call near ptr sub_411e70
add esp, 8
test al, al
je short loc_41ab04
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 050h]
push esi
push eax
push ecx
call near ptr sub_419f00
add esp, 0Ch
test al, al
je short loc_41ab04
mov bl, 1
jmp short loc_41ab04
loc_41aadb:
mov eax, dword ptr ds:[unk_9689d4]
mov edx, eax
dec eax
test edx, edx
mov dword ptr ds:[unk_9689d4], eax
jne short loc_41ab04
mov dword ptr ds:[unk_9689d8], edx
jmp short loc_41ab04
loc_41aaf4:
mov eax, dword ptr ds:[unk_8a5b1c]
mov dword ptr ds:[unk_9689d8], esi
mov dword ptr ds:[unk_9689d4], eax
loc_41ab04:
mov edi, dword ptr [edi + 4]
test edi, edi
jne near ptr loc_41a9c4
pop esi
pop ebp
loc_41ab11:
pop edi
mov al, bl
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
