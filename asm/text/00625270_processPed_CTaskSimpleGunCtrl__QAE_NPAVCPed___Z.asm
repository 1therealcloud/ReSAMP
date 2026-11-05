.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D:near
extern _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern __ftol2:near
extern _eh_handler_625270:near
extern _rand:near
extern dummy_6924B0:near
extern fOne:byte
extern fZero:byte
extern random:near
extern sub_61e040:near
extern sub_61e200:near
extern sub_624dc0:near
extern unk_858b38:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_858cec:byte
extern unk_858f34:byte
extern unk_8d2e78:byte
public ?processPed@CTaskSimpleGunCtrl@@QAE_NPAVCPed@@@Z
public loc_6252b4
public loc_6252bb
public loc_6252eb
public loc_625368
public loc_62536a
public loc_625392
public loc_6253ce
public loc_625418
public loc_625439
public loc_625465
public loc_62549c
public loc_6254b3
public loc_6254c9
public loc_6254eb
public loc_625524
public loc_62553a
public loc_625541
public loc_62554a
public loc_62555f
public loc_6255b7
public loc_6255d9
public loc_6255eb
public loc_6255ef
public loc_6255fd
public loc_625613
public loc_62561d
public loc_62563d
public loc_625645
public def_625533
public loc_62567b
public loc_62568e
public loc_62569f
public loc_6256b9
public loc_6256bd
public loc_6256e7
public loc_6256f5
public loc_6256fc
public loc_625719
public loc_625739
public loc_625768
public loc_625797
public loc_6257bb
public loc_6257d5
public loc_6257e2
public loc_6257e9
public loc_625802
public loc_62582d
public loc_625831
public loc_62583e
public loc_62584a
public loc_62584d
public loc_625887
public loc_625893
public loc_625896
public loc_6258cb
public loc_625927
public loc_62592b
public loc_625955
public loc_625988
public loc_62598a
public jpt_625533
.text segment byte public use32 'CODE'
?processPed@CTaskSimpleGunCtrl@@QAE_NPAVCPed@@@Z:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_625270
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
push edi
xor edi, edi
test al, al
je short loc_6252eb
mov esi, dword ptr [esp + 048h]
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
cmp eax, edi
je short loc_6252bb
mov cl, byte ptr [eax + 038h]
cmp cl, 4
jb short loc_6252b4
mov cl, 4
loc_6252b4:
mov byte ptr [eax + 038h], cl
mov byte ptr [eax + 0Bh], 0
loc_6252bb:
test dword ptr [esi + 046Ch], 04000000h
db 0Fh,084h,02Ah,04h,00h,00h ; je 0x6256f5
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
db 0Fh,084h,015h,04h,00h,00h ; je 0x6256f5
mov ecx, dword ptr [esi + 047Ch]
db 0E9h,0FCh,03h,00h,00h ; jmp 0x6256e7
loc_6252eb:
mov ebp, dword ptr [esp + 048h]
push 1
mov ecx, ebp
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
cmp byte ptr [esi + 02Eh], 6
mov dword ptr [esp + 010h], edi
mov byte ptr [esp + 048h], 0
jge near ptr loc_625418
mov eax, dword ptr [ebp + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_625392
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, edi
mov dword ptr [esp + 040h], edi
je short loc_625368
xor ecx, ecx
mov cl, byte ptr [esi + 03Ah]
xor edx, edx
mov dx, word ptr [esi + 02Ch]
push ecx
lea ecx, [esi + 010h]
mov ebx, dword ptr [ecx]
push edx
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash
jmp short loc_62536a
loc_625368:
xor eax, eax
loc_62536a:
mov ecx, dword ptr [ebp + 047Ch]
push edi
push eax
add ecx, 4
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov dword ptr [esi + 034h], edi
mov byte ptr [esi + 038h], 0
mov byte ptr [esi + 03Ah], 0
jmp near ptr loc_625418
loc_625392:
mov eax, dword ptr [ebp + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
je short loc_6253ce
mov eax, dword ptr [ebp + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push edi
push 1
push ebp
mov ecx, eax
call dword ptr [edx + 018h]
db 0E9h,0BAh,05h,00h,00h ; jmp 0x625988
loc_6253ce:
mov al, byte ptr [esi + 038h]
test al, al
je short loc_625418
mov dword ptr [esi + 034h], edi
mov byte ptr [esi + 038h], 0
mov eax, dword ptr [ebp + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
xor ecx, ecx
mov cx, word ptr [esi + 02Ch]
lea edx, [esi + 010h]
mov ebx, dword ptr [edx]
push ecx
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov ebx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], ebx
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 0Ch]
push ecx
push ebp
mov ecx, eax
call near ptr sub_624dc0
loc_625418:
mov ecx, dword ptr [ebp + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ebx, eax
mov eax, dword ptr [ebp + 0598h]
cmp eax, 7
mov dword ptr [esp + 018h], ebx
jl short loc_625439
cmp eax, 0Fh
jle short loc_625465
loc_625439:
cmp eax, 6
jne short loc_6254b3
cmp dword ptr [ebp + 0534h], 1
jne short loc_6254b3
cmp dword ptr [ebp + 0538h], 1
jne short loc_6254b3
cmp ebx, edi
je short loc_6254c9
mov eax, dword ptr [ebx + 030h]
cmp eax, edi
je short loc_6254b3
mov edx, dword ptr [eax + 018h]
shr edx, 1
test dl, 1
je short loc_6254b3
loc_625465:
mov eax, dword ptr [ebp + 018h]
push 0BEh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
cmp ecx, edi
je short loc_62549c
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6254b3
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6254b3
loc_62549c:
mov ecx, dword ptr [ebp + 018h]
push 040800000h
push 0BEh
push edi
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_6254b3:
cmp ebx, edi
je short loc_6254c9
mov dl, byte ptr [ebx + 0Ch]
test dl, dl
setne dl
mov byte ptr [esi + 039h], dl
mov eax, dword ptr [ebx + 030h]
cmp eax, edi
jne short loc_6254eb
loc_6254c9:
movsx eax, byte ptr [ebp + 0718h]
imul eax, eax, 01Ch
mov edi, dword ptr [eax + ebp*1 + 05A0h]
mov ecx, ebp
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
loc_6254eb:
movsx ecx, byte ptr [ebp + 0718h]
imul ecx, ecx, 01Ch
mov dword ptr [esp + 014h], eax
cmp dword ptr [ecx + ebp*1 + 05A4h], 2
mov edx, 3
jne short loc_625524
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 0Ch
test cl, 1
je short loc_625524
mov dword ptr [esp + 010h], 4
db 0E9h,026h,01h,00h,00h ; jmp 0x62564a
loc_625524:
mov al, byte ptr [esi + 02Eh]
movsx ecx, al
cmp ecx, 6
db 0Fh,087h,017h,01h,00h,00h ; ja 0x62564a
db 0FFh,024h,08Dh,0A0h,059h,062h,00h ; jmp dword ptr [ecx*4 + 0x6259a0]
loc_62553a:
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
jne short loc_62554a
loc_625541:
mov dword ptr [esp + 010h], edx
jmp near ptr def_625533
loc_62554a:
cmp al, 1
mov dword ptr [esp + 010h], 1
jne near ptr def_625533
jmp near ptr loc_625645
loc_62555f:
mov eax, dword ptr [esi + 034h]
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb near ptr loc_6255fd
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 034h], 0FFFFFFFFh
mov di, word ptr [edx + 020h]
cmp di, 1
mov word ptr [esi + 02Ch], di
jle short loc_6255ef
mov al, byte ptr [ebp + 0719h]
cmp al, 064h
jae short loc_6255ef
movzx ecx, al
shl ecx, 2
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
movsx eax, di
cmp eax, edx
jl short loc_6255b7
mov eax, edx
loc_6255b7:
push 2
push 0
mov word ptr [esi + 02Ch], ax
call near ptr random
movsx ecx, word ptr [esi + 02Ch]
sub ecx, eax
add esp, 8
cmp ecx, 1
jge short loc_6255d9
mov ecx, 1
jmp short loc_6255eb
loc_6255d9:
push 2
push 0
call near ptr random
movsx ecx, word ptr [esi + 02Ch]
add esp, 8
sub ecx, eax
loc_6255eb:
mov word ptr [esi + 02Ch], cx
loc_6255ef:
test ebx, ebx
je short def_625533
mov dx, word ptr [esi + 02Ch]
mov word ptr [ebx + 034h], dx
jmp short def_625533
loc_6255fd:
cmp eax, -1
jne short loc_625613
test ebx, ebx
je short loc_625613
cmp byte ptr [ebx + 010h], 3
je short loc_625613
mov dword ptr [esi + 034h], 0
loc_625613:
mov dword ptr [esp + 010h], 1
jmp short def_625533
loc_62561d:
test ebx, ebx
je near ptr loc_625541
cmp byte ptr [ebx + 010h], 4
jne near ptr loc_625541
mov dword ptr [esp + 010h], 6
mov byte ptr [esi + 02Eh], 6
jmp short def_625533
loc_62563d:
mov dword ptr [esp + 010h], 6
loc_625645:
mov byte ptr [esp + 048h], 1
def_625533:
mov edi, dword ptr [esi + 028h]
cmp edi, -1
jle short loc_62567b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, edi
sub ecx, eax
mov eax, 0
sets al
dec eax
and eax, ecx
mov dword ptr [esi + 028h], eax
loc_62567b:
mov al, byte ptr [esp + 048h]
test al, al
jne short loc_62568e
mov eax, dword ptr [esi + 028h]
test eax, eax
jne near ptr loc_625719
loc_62568e:
test ebx, ebx
je short loc_6256b9
cmp byte ptr [esi + 02Eh], 6
jne short loc_62569f
mov al, byte ptr [ebx + 8]
test al, al
jne short loc_6256b9
loc_62569f:
mov al, byte ptr [ebx + 0Bh]
test al, al
je short loc_6256bd
mov al, byte ptr [ebx + 010h]
cmp al, 2
je short loc_6256bd
cmp al, 3
je short loc_6256bd
mov byte ptr [ebx + 038h], 2
mov byte ptr [ebx + 0Bh], 0
loc_6256b9:
mov byte ptr [esi + 8], 1
loc_6256bd:
mov al, byte ptr [esi + 8]
test al, al
je short loc_6256fc
test dword ptr [ebp + 046Ch], 04000000h
je short loc_6256f5
mov ecx, dword ptr [ebp + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_6256f5
mov ecx, dword ptr [ebp + 047Ch]
loc_6256e7:
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr dummy_6924B0
loc_6256f5:
mov al, 1
jmp near ptr loc_62598a
loc_6256fc:
mov eax, dword ptr [esi + 028h]
test eax, eax
jne short loc_625719
test ebx, ebx
je short loc_625719
mov eax, dword ptr [esi + 0Ch]
push 6
push eax
push ebp
mov ecx, ebx
mov byte ptr [esi + 02Eh], 6
call near ptr sub_61e040
loc_625719:
mov eax, dword ptr [esi + 034h]
test eax, eax
jne short loc_625797
mov ecx, dword ptr ds:[unk_8d2e78]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 034h], ecx
cmp dword ptr [edx], 2
jne short loc_625739
mov eax, ecx
shl eax, 1
mov dword ptr [esi + 034h], eax
loc_625739:
call near ptr _rand
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858f34]
fild dword ptr [esi + 034h]
jge short loc_625768
fadd dword ptr ds:[unk_858c54]
loc_625768:
movzx edx, byte ptr [ebp + 0719h]
fmulp st(1), st(0)
mov dword ptr [esp + 048h], edx
fild dword ptr [esp + 048h]
fmul dword ptr [esi + 030h]
fmul dword ptr ds:[unk_858cec]
fdivp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esi + 034h], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ecx
mov dword ptr [esi + 034h], eax
loc_625797:
mov edi, dword ptr [esp + 010h]
xor bl, bl
cmp di, 3
jne short loc_6257bb
mov edx, dword ptr [esi + 0Ch]
push edx
push ebp
call near ptr sub_61e200
add esp, 8
test al, al
je short loc_6257bb
mov edi, 5
jmp short loc_6257e9
loc_6257bb:
mov eax, dword ptr [ebp + 046Ch]
shr eax, 01Ah
and eax, 1
je short loc_6257d5
test dword ptr [ebp + 0474h], 040000h
jne short loc_6257e2
loc_6257d5:
test eax, eax
jne short loc_6257e9
test byte ptr [ebp + 0476h], 1
je short loc_6257e9
loc_6257e2:
mov edi, 1
mov bl, 1
loc_6257e9:
mov edx, dword ptr [esp + 018h]
test edx, edx
je short loc_625802
mov eax, dword ptr [esi + 0Ch]
push edi
push eax
push ebp
mov ecx, edx
call near ptr sub_61e040
mov edx, dword ptr [esp + 018h]
loc_625802:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
jne short loc_625831
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_62582d
fld dword ptr [esi + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_625988
loc_62582d:
test ecx, ecx
je short loc_625887
loc_625831:
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_62583e
lea edx, [ebp + 4]
loc_62583e:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_62584a
add eax, 030h
jmp short loc_62584d
loc_62584a:
lea eax, [ecx + 4]
loc_62584d:
fld dword ptr [eax]
fsub dword ptr [edx]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 018h]
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [esp + 028h], eax
jmp short loc_6258cb
loc_625887:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_625893
add eax, 030h
jmp short loc_625896
loc_625893:
lea eax, [ebp + 4]
loc_625896:
fld dword ptr [esi + 010h]
fsub dword ptr [eax]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esi + 014h]
mov dword ptr [esp + 020h], ecx
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 018h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], eax
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 028h], ecx
loc_6258cb:
test edx, edx
fld dword ptr [esp + 020h]
fchs
fld dword ptr [esp + 024h]
fpatan
fstp dword ptr [ebp + 055Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 048h]
je short loc_625955
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_858b44]
fnstsw ax
test ah, 5
jp short loc_625927
cmp byte ptr [edx + 010h], 3
jne short loc_62592b
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 5
test cl, 1
jne short loc_62592b
loc_625927:
test bl, bl
je short loc_625955
loc_62592b:
test dword ptr [ebp + 046Ch], 0200000h
jne short loc_625955
lea eax, [esp + 018h]
push eax
mov ecx, edx
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 03F800000h
call near ptr _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D
jmp short loc_625988
loc_625955:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_625988
mov eax, dword ptr [ebp + 0478h]
test ah, 2
jne short loc_625988
mov ecx, dword ptr [esp + 014h]
fld dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 048h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_625988
mov dword ptr [esi + 028h], 0
loc_625988:
xor al, al
loc_62598a:
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 034h
ret 4
db 090h
jpt_625533:
dd offset loc_625613
db 03Ah,055h,062h,00h,03Ah,055h,062h,00h,05Fh,055h,062h,00h,01Dh,056h,062h,00h
db 041h,055h,062h,00h,03Dh,056h,062h,00h,090h,090h,090h,090h
.text ends
end
