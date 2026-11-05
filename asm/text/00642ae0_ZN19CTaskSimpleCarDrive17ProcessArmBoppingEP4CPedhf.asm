.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern _RtQuatRotate:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle17SetWindowOpenFlagEh:near
extern _ZN8CVehicle19ClearWindowOpenFlagEh:near
extern _ZN8CWeather4RainE:byte
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle13CanPedLeanOutEP4CPed:near
extern fZero:byte
extern random:near
extern sub_642760:near
extern sub_64ee10:near
extern unk_858cb4:byte
extern unk_858ee8:byte
extern unk_858f34:byte
extern unk_859a44:byte
extern unk_86ebe0:byte
extern unk_86ebec:byte
extern unk_86ebf0:byte
extern unk_86ebf4:byte
extern unk_c1cdc8:byte
public _ZN19CTaskSimpleCarDrive17ProcessArmBoppingEP4CPedhf
public loc_642b48
public loc_642b54
public loc_642b60
public loc_642b6c
public loc_642b76
public loc_642b7b
public loc_642b9c
public loc_642ba8
public loc_642c38
public loc_642c3a
public loc_642c99
public loc_642d02
public loc_642d19
public loc_642d30
public loc_642d6c
public loc_642d87
public loc_642dc7
public loc_642dd7
public loc_642ddd
public loc_642e07
public loc_642e47
public loc_642e52
public loc_642e55
public loc_642e64
public loc_642e66
public loc_642e68
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDrive17ProcessArmBoppingEP4CPedhf:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_642e68
fld dword ptr ds:[_ZN8CWeather4RainE]
mov ecx, dword ptr [esi + 058Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_642b48
push 0Ah
call near ptr _ZN8CVehicle19ClearWindowOpenFlagEh
mov ecx, dword ptr [esi + 058Ch]
push 8
call near ptr _ZN8CVehicle19ClearWindowOpenFlagEh
mov ecx, dword ptr [esi + 058Ch]
push 0Bh
call near ptr _ZN8CVehicle19ClearWindowOpenFlagEh
mov ecx, dword ptr [esi + 058Ch]
push 9
call near ptr _ZN8CVehicle19ClearWindowOpenFlagEh
mov byte ptr [esp + 028h], 0
jmp short loc_642b7b
loc_642b48:
cmp dword ptr [ecx + 0460h], esi
jne short loc_642b54
push 0Ah
jmp short loc_642b76
loc_642b54:
cmp dword ptr [ecx + 0464h], esi
jne short loc_642b60
push 8
jmp short loc_642b76
loc_642b60:
cmp dword ptr [ecx + 0468h], esi
jne short loc_642b6c
push 0Bh
jmp short loc_642b76
loc_642b6c:
cmp dword ptr [ecx + 046Ch], esi
jne short loc_642b7b
push 9
loc_642b76:
call near ptr _ZN8CVehicle17SetWindowOpenFlagEh
loc_642b7b:
mov eax, dword ptr [esi + 058Ch]
cmp dword ptr [eax + 0464h], esi
push ebx
push ebp
mov ebp, 0A2h
mov dword ptr [esp + 02Ch], ebp
je short loc_642b9c
cmp dword ptr [eax + 046Ch], esi
jne short loc_642ba8
loc_642b9c:
mov dword ptr [esp + 02Ch], 0A3h
mov ebp, dword ptr [esp + 02Ch]
loc_642ba8:
mov eax, dword ptr [esi + 018h]
push ebp
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebx, eax
mov al, byte ptr [esp + 038h]
add esp, 8
test al, al
je near ptr loc_642e47
mov al, byte ptr [edi + 05Ch]
test al, 2
jne near ptr loc_642d87
push 03E8h
push 0
call near ptr random
add esp, 8
cmp eax, 03E3h
jle near ptr loc_642e66
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [eax + 0594h]
test ecx, ecx
mov bl, 1
jne near ptr loc_642d30
push esi
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov ecx, dword ptr [edi + 8]
add esp, 8
mov ebp, eax
push ebp
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
ja short loc_642c38
mov ecx, dword ptr [edi + 8]
push ebp
push ecx
call near ptr sub_64ee10
add esp, 8
test al, al
jne short loc_642c38
mov ecx, dword ptr [edi + 8]
push esi
call near ptr _ZNK8CVehicle13CanPedLeanOutEP4CPed
test al, al
jne short loc_642c3a
loc_642c38:
xor bl, bl
loc_642c3a:
mov ecx, dword ptr [edi + 8]
movsx edx, word ptr [ecx + 022h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 05Ch]
add eax, 078h
mov ebp, dword ptr [eax]
mov dword ptr [esp + 010h], ebp
mov ebp, dword ptr [eax + 4]
fld dword ptr [esp + 010h]
mov eax, dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 014h], ebp
fnstsw ax
test ah, 044h
jp short loc_642c99
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_642c99
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_642e66
loc_642c99:
mov edx, dword ptr [edx + 05Ch]
fld dword ptr [esp + 018h]
add edx, 030h
mov eax, dword ptr [edx]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], eax
test byte ptr [ecx + 0429h], 8
mov dword ptr [esp + 024h], edx
fsub dword ptr [esp + 024h]
jne near ptr loc_642e64
mov eax, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
mov edx, dword ptr [ecx + unk_c1cdc8]
shr edx, 3
test dl, 1
je short loc_642d02
fcom dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jnp near ptr loc_642e64
fcomp dword ptr ds:[unk_86ebf4]
jmp short loc_642d19
loc_642d02:
fcom dword ptr ds:[unk_86ebf0]
fnstsw ax
test ah, 5
jnp near ptr loc_642e64
fcomp dword ptr ds:[unk_86ebec]
loc_642d19:
fnstsw ax
test ah, 041h
je near ptr loc_642e66
test bl, bl
je near ptr loc_642e66
mov ebp, dword ptr [esp + 02Ch]
loc_642d30:
mov eax, dword ptr [esi + 018h]
push 040800000h
push ebp
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov eax, dword ptr [edi + 020h]
add esp, 010h
cmp eax, -1
jne short loc_642d6c
push esi
mov ecx, edi
call near ptr sub_642760
mov al, byte ptr [edi + 05Ch]
mov ecx, dword ptr [edi + 020h]
pop ebp
or al, 2
pop ebx
mov dword ptr [edi + 048h], ecx
mov byte ptr [edi + 05Ch], al
pop edi
pop esi
add esp, 018h
ret 0Ch
loc_642d6c:
mov al, byte ptr [edi + 05Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop ebp
or al, 2
pop ebx
mov dword ptr [edi + 048h], edx
mov byte ptr [edi + 05Ch], al
pop edi
pop esi
add esp, 018h
ret 0Ch
loc_642d87:
test ebx, ebx
je near ptr loc_642e55
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 5
jp short loc_642e07
fld dword ptr ds:[fZero]
fld dword ptr [edi + 02Ch]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 1
jne short loc_642dc7
fstp st(0)
fld dword ptr [edi + 02Ch]
fsub dword ptr ds:[unk_858f34]
fmul dword ptr ds:[unk_858cb4]
loc_642dc7:
cmp ebp, 0A2h
jne short loc_642dd7
mov eax, dword ptr [esi + 049Ch]
jmp short loc_642ddd
loc_642dd7:
mov eax, dword ptr [esi + 04A0h]
loc_642ddd:
mov eax, dword ptr [eax + 010h]
fchs
push 1
push ecx
fstp dword ptr [esp]
push offset unk_86ebe0
push eax
call near ptr _RtQuatRotate
mov eax, dword ptr [esi + 0470h]
add esp, 010h
or eax, 04000h
mov dword ptr [esi + 0470h], eax
loc_642e07:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [edi + 048h]
cmp ecx, 01388h
jbe short loc_642e66
push 03E8h
push 0
call near ptr random
add esp, 8
cmp eax, 03E3h
jle short loc_642e66
mov dword ptr [ebx + 01Ch], 0C0800000h
mov al, byte ptr [edi + 05Ch]
pop ebp
and al, 0FDh
pop ebx
mov byte ptr [edi + 05Ch], al
pop edi
pop esi
add esp, 018h
ret 0Ch
loc_642e47:
test ebx, ebx
je short loc_642e52
mov dword ptr [ebx + 01Ch], 0C0800000h
loc_642e52:
mov al, byte ptr [edi + 05Ch]
loc_642e55:
pop ebp
and al, 0FDh
pop ebx
mov byte ptr [edi + 05Ch], al
pop edi
pop esi
add esp, 018h
ret 0Ch
loc_642e64:
fstp st(0)
loc_642e66:
pop ebp
pop ebx
loc_642e68:
pop edi
pop esi
add esp, 018h
ret 0Ch
.text ends
end
