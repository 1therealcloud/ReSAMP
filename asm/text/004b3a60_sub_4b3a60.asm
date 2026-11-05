.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern fZero:byte
extern g_blendDist_:byte
extern sub_44e480:near
extern sub_4abda0:near
extern sub_4abdc0:near
extern sub_4d6a70:near
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_858fc8:byte
extern unk_969173:byte
public sub_4b3a60
public loc_4b3ad7
public loc_4b3ae8
public loc_4b3b04
public loc_4b3b25
public loc_4b3b59
public loc_4b3b5c
public loc_4b3bba
public loc_4b3be6
public loc_4b3c33
public loc_4b3c4d
public loc_4b3c57
public loc_4b3c5f
public loc_4b3c77
public loc_4b3c86
public loc_4b3c8f
public loc_4b3c98
public loc_4b3ca1
public loc_4b3ca8
public loc_4b3ce9
public loc_4b3d00
public loc_4b3d0a
public loc_4b3d14
public loc_4b3d1c
public loc_4b3d37
public loc_4b3d5b
public loc_4b3d67
public loc_4b3d73
public loc_4b3d7f
public loc_4b3d8e
public loc_4b3d97
public loc_4b3da0
public loc_4b3da9
public loc_4b3db8
public loc_4b3dc9
public loc_4b3dd9
public loc_4b3dea
public loc_4b3dfe
public loc_4b3e05
public loc_4b3e1f
public loc_4b3e2d
public loc_4b3e5a
public loc_4b3e67
public loc_4b3e74
public loc_4b3e7e
public loc_4b3ef6
public loc_4b3efd
public loc_4b3f08
public loc_4b3f3c
public loc_4b3f74
public loc_4b3f84
public loc_4b3f94
public loc_4b3fa4
.text segment byte public use32 'CODE'
sub_4b3a60:
sub esp, 024h
push ebx
push ebp
mov ebp, dword ptr [esp + 030h]
push esi
mov esi, ecx
push edi
mov dword ptr [esi + 028h], 0
mov dword ptr [esi + 02Ch], 0Fh
mov dword ptr [esi + 030h], 040800000h
mov dword ptr [esi + 034h], 03F800000h
mov eax, dword ptr [ebp + 046Ch]
mov edi, 0100h
db 085h,0C7h ; test edi, eax
mov dword ptr [esp + 010h], 0
jne short loc_4b3ad7
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_4b3ae8
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_4b3ae8
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
push esi
push 1
push ebp
mov ecx, eax
call dword ptr [edx + 018h]
test al, al
jne short loc_4b3ae8
loc_4b3ad7:
mov dword ptr [esi + 02Ch], 0BFh
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 8
loc_4b3ae8:
cmp dword ptr [esi + 01Ch], 035h
db 0Fh,084h,04h,04h,00h,00h ; je 0x4b3ef6
test dword ptr [ebp + 040h], edi
je short loc_4b3b04
test byte ptr [ebp + 046Ch], 1
db 0Fh,084h,0F2h,03h,00h,00h ; je 0x4b3ef6
loc_4b3b04:
mov eax, dword ptr [esi + 014h]
xor edi, edi
test eax, eax
je short loc_4b3b25
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_4b3b25
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
mov edi, eax
loc_4b3b25:
push 0
push 5
lea edx, [esp + 030h]
push edx
mov ecx, ebp
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4b3b59
add eax, 030h
jmp short loc_4b3b5c
loc_4b3b59:
lea eax, [ebp + 4]
loc_4b3b5c:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858cc4]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_4b3be6
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_4b3be6
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0CFh
je short loc_4b3bba
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0CDh
jne short loc_4b3be6
loc_4b3bba:
or byte ptr [esi + 025h], 2
mov eax, dword ptr [ebp + 018h]
push 0800h
push eax
call near ptr sub_4d6a70
add esp, 8
neg eax
sbb eax, eax
and eax, 3
add eax, 024h
mov dword ptr [esi + 02Ch], eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 8
loc_4b3be6:
mov bl, byte ptr [esi + 024h]
test bl, bl
jne short loc_4b3c33
test edi, edi
je short loc_4b3c33
mov ecx, edi
call near ptr sub_4abdc0
test al, al
je short loc_4b3c33
cmp byte ptr [edi + 024h], 4
jl short loc_4b3c33
cmp byte ptr [edi + 025h], 2
jg short loc_4b3c33
mov ecx, edi
call near ptr sub_4abda0
mov dword ptr [esi + 028h], eax
movsx ecx, byte ptr [edi + 025h]
add ecx, 0DBh
mov dword ptr [esi + 02Ch], ecx
mov dword ptr [esi + 030h], 041800000h
mov dword ptr [esp + 010h], 03F800000h
db 0E9h,0D2h,01h,00h,00h ; jmp 0x4b3e05
loc_4b3c33:
mov eax, dword ptr [esi + 01Ch]
cmp eax, 036h
db 0Fh,087h,0C6h,01h,00h,00h ; ja 0x4b3e05
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x4b3f3c]
dd offset loc_4b3f3c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x4b3f08]
dd offset loc_4b3f08
loc_4b3c4d:
mov dword ptr [esp + 010h], 03F000000h
jmp short loc_4b3c5f
loc_4b3c57:
mov dword ptr [esp + 010h], 03FC00000h
loc_4b3c5f:
mov al, byte ptr [esi + 041h]
test al, al
je short loc_4b3c77
mov dword ptr [esi + 02Ch], 013h
mov dword ptr [esp + 010h], 0
db 0EBh,031h ; jmp 0x4b3ca8
loc_4b3c77:
movzx eax, bl
cmp eax, 3
db 077h,029h ; ja 0x4b3ca8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b3f74]
dd offset loc_4b3f74
loc_4b3c86:
mov dword ptr [esi + 02Ch], 018h
jmp short loc_4b3ca8
loc_4b3c8f:
mov dword ptr [esi + 02Ch], 019h
jmp short loc_4b3ca8
loc_4b3c98:
mov dword ptr [esi + 02Ch], 01Ah
jmp short loc_4b3ca8
loc_4b3ca1:
mov dword ptr [esi + 02Ch], 01Bh
loc_4b3ca8:
mov eax, dword ptr [esi + 014h]
test eax, eax
db 0Fh,084h,052h,01h,00h,00h ; je 0x4b3e05
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
db 0Fh,085h,043h,01h,00h,00h ; jne 0x4b3e05
mov eax, dword ptr [eax + 0480h]
test eax, eax
db 0Fh,084h,035h,01h,00h,00h ; je 0x4b3e05
test byte ptr [eax + 034h], 2
je short loc_4b3ce9
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 010h]
db 0E9h,01Ch,01h,00h,00h ; jmp 0x4b3e05
loc_4b3ce9:
push 4
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 014h]
add esp, 4
fstp dword ptr [esp + 010h]
db 0E9h,05h,01h,00h,00h ; jmp 0x4b3e05
loc_4b3d00:
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_4b3d1c
loc_4b3d0a:
mov dword ptr [esp + 010h], 040000000h
jmp short loc_4b3d1c
loc_4b3d14:
mov dword ptr [esp + 010h], 03F000000h
loc_4b3d1c:
mov al, byte ptr [esi + 041h]
test al, al
je short loc_4b3d37
mov dword ptr [esi + 02Ch], 0Fh
mov dword ptr [esp + 010h], 0
db 0E9h,0CEh,00h,00h,00h ; jmp 0x4b3e05
loc_4b3d37:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 075h,02Bh ; jne 0x4b3d73
movzx eax, bl
cmp eax, 3
db 0Fh,087h,0B1h,00h,00h,00h ; ja 0x4b3e05
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b3f84]
dd offset loc_4b3f84
loc_4b3d5b:
mov dword ptr [esi + 02Ch], 018h
db 0E9h,09Eh,00h,00h,00h ; jmp 0x4b3e05
loc_4b3d67:
mov dword ptr [esi + 02Ch], 01Ah
db 0E9h,092h,00h,00h,00h ; jmp 0x4b3e05
loc_4b3d73:
mov dword ptr [esi + 02Ch], 0Fh
db 0E9h,086h,00h,00h,00h ; jmp 0x4b3e05
loc_4b3d7f:
movzx eax, bl
cmp eax, 3
db 077h,07Eh ; ja 0x4b3e05
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b3f94]
dd offset loc_4b3f94
loc_4b3d8e:
mov dword ptr [esi + 02Ch], 019h
db 0EBh,06Eh ; jmp 0x4b3e05
loc_4b3d97:
mov dword ptr [esi + 02Ch], 01Bh
db 0EBh,065h ; jmp 0x4b3e05
loc_4b3da0:
mov dword ptr [esi + 02Ch], 011h
db 0EBh,05Ch ; jmp 0x4b3e05
loc_4b3da9:
movzx eax, bl
cmp eax, 3
db 077h,054h ; ja 0x4b3e05
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4b3fa4]
dd offset loc_4b3fa4
loc_4b3db8:
mov eax, dword ptr [esi + 020h]
cmp eax, 5
jne short loc_4b3dc9
mov dword ptr [esi + 02Ch], 016h
jmp short loc_4b3e05
loc_4b3dc9:
xor edx, edx
cmp eax, 6
setne dl
add edx, 017h
mov dword ptr [esi + 02Ch], edx
jmp short loc_4b3e05
loc_4b3dd9:
mov eax, dword ptr [esi + 020h]
cmp eax, 5
jne short loc_4b3dea
mov dword ptr [esi + 02Ch], 016h
jmp short loc_4b3e05
loc_4b3dea:
xor ecx, ecx
cmp eax, 6
setne cl
dec ecx
and ecx, 0FFFFFFFDh
add ecx, 01Ah
mov dword ptr [esi + 02Ch], ecx
jmp short loc_4b3e05
loc_4b3dfe:
mov dword ptr [esi + 02Ch], 08Ch
loc_4b3e05:
mov al, byte ptr ds:[unk_969173]
test al, al
je short loc_4b3e2d
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_4b3e1f
cmp eax, 1
je short loc_4b3e1f
cmp eax, 02Eh
jne short loc_4b3e2d
loc_4b3e1f:
fld dword ptr [esp + 010h]
fmul dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 010h]
loc_4b3e2d:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4b3efd
mov esi, dword ptr [esi + 014h]
test esi, esi
je near ptr loc_4b3efd
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_4b3e5a
lea ebx, [esi + 4]
loc_4b3e5a:
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_4b3e67
lea edi, [ebp + 4]
loc_4b3e67:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4b3e74
lea edx, [esi + 4]
loc_4b3e74:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_4b3e7e
lea eax, [ebp + 4]
loc_4b3e7e:
fld dword ptr [edx]
lea ecx, [esp + 014h]
fsub dword ptr [eax]
fstp dword ptr [esp + 014h]
fld dword ptr [ebx + 4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 018h]
call near ptr sub_44e480
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858fc8]
mov ecx, dword ptr [ebp + 046Ch]
fld dword ptr [esp + 014h]
and ecx, 0FFFFFFFCh
sub esp, 0Ch
fmul st(0), st(1)
mov dword ptr [ebp + 046Ch], ecx
mov edx, esp
mov dword ptr [esp + 030h], 040A00000h
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx], eax
fmul dword ptr [esp + 024h]
mov eax, dword ptr [esp + 030h]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 4], ecx
mov ecx, ebp
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 8
loc_4b3ef6:
mov dword ptr [esi + 02Ch], 08Ch
loc_4b3efd:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 8
nop
loc_4b3f08:
dd offset loc_4b3c4d
dd offset loc_4b3c57
dd offset loc_4b3c5f
dd offset loc_4b3d7f
dd offset loc_4b3d73
dd offset loc_4b3d1c
dd offset loc_4b3d00
dd offset loc_4b3d0a
dd offset loc_4b3d14
dd offset loc_4b3da9
dd offset loc_4b3dfe
dd offset loc_4b3da0
dd offset loc_4b3e05
loc_4b3f3c:
db 00h,00h,01h,00h,02h,01h,01h,01h,01h,00h,01h,02h,02h,02h,02h,02h
db 03h,04h,04h,0Ch,0Ch,0Ch,05h,05h,06h,07h,07h,07h,05h,05h,08h,08h
db 05h,05h,05h,03h,03h,04h,07h,03h,0Ch,04h,04h,0Ch,0Ch,0Ch,00h,0Ch
db 0Ch,09h,09h,03h,05h,0Ah,0Bh,090h
loc_4b3f74:
dd offset loc_4b3c86
dd offset loc_4b3c8f
dd offset loc_4b3c98
dd offset loc_4b3ca1
loc_4b3f84:
dd offset loc_4b3d5b
dd offset loc_4b3d8e
dd offset loc_4b3d67
dd offset loc_4b3d97
loc_4b3f94:
dd offset loc_4b3d5b
dd offset loc_4b3d8e
dd offset loc_4b3d67
dd offset loc_4b3d97
loc_4b3fa4:
dd offset loc_4b3dd9
dd offset loc_4b3d8e
dd offset loc_4b3db8
dd offset loc_4b3d97
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
