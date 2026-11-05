.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern CEventDeadPed__ctor:near
extern CEventDeadPed__dtor:near
extern _Z13FindPlayerPedi:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN13CLocalisation5BloodEv:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN4CPed17RemoveWeaponAnimsEif:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern _ZN4CPed18CreateDeadPedMoneyEv:near
extern _ZN4CPed23DeadPedMakesTyresBloodyEv:near
extern _ZN4CPed26CreateDeadPedWeaponPickupsEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN8CShadows17StoreStaticShadowEjhP9RwTextureP7CVectorffffshhhfffbf:near
extern _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf:near
extern _ZNK4CPed8IsPlayerEv:near
extern __CIasin:near
extern _eh_handler_630600:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern gpBloodPoolTex:byte
extern sub_56ce80:near
extern sub_56cf20:near
extern unk_858c54:byte
extern unk_85b900:byte
extern unk_86dec8:byte
extern unk_86decc:byte
public _ZN15CTaskSimpleDead10ProcessPedEP4CPed
public loc_630674
public loc_630684
public loc_63068c
public loc_6306ae
public loc_6306b3
public loc_6306e9
public loc_6306eb
public loc_630702
public loc_630761
public loc_6307b5
public loc_6307f0
public loc_630843
public loc_63084c
public loc_630858
public loc_6308c6
public loc_6308d2
public loc_6308d6
public loc_630911
public loc_63091b
public loc_630923
public loc_630932
public loc_630971
public loc_630980
public loc_630997
public loc_63099d
public loc_6309c0
public loc_6309d4
public loc_6309e0
public loc_6309e3
public loc_630a2a
public loc_630a3e
public loc_630a4a
public loc_630a4d
public loc_630a94
public loc_630aa7
public loc_630ab3
public loc_630ab6
public loc_630afd
public loc_630b11
public loc_630b1d
public loc_630b20
public loc_630b67
public loc_630b7b
public loc_630b87
public loc_630b8a
public loc_630bd1
public loc_630be5
public loc_630bf1
public loc_630bf4
public loc_630c3b
public loc_630c4f
public loc_630c5b
public loc_630c5e
public loc_630ca5
public loc_630cb9
public loc_630cc5
public loc_630cc8
public loc_630d0f
public loc_630d50
public loc_630d90
public loc_630d9a
public loc_630dc6
public loc_630dcb
public loc_630dce
public loc_630de3
public loc_630e1a
public loc_630e6d
public loc_630eb2
public loc_630ec5
public loc_630efb
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDead10ProcessPedEP4CPed:
push -1
push offset _eh_handler_630600
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
push ebx
push ebp
mov ebp, ecx
mov al, byte ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [esp + 054h]
xor bl, bl
test al, 1
push edi
mov dword ptr [esp + 014h], ebp
mov byte ptr [esp + 013h], 0
mov edi, 0FFFFFFFEh
je near ptr loc_6307b5
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_63068c
mov eax, dword ptr [esi + 058Ch]
push esi
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
add esp, 8
cmp eax, 0Ah
je short loc_630674
cmp eax, 0Bh
je short loc_630674
mov ecx, dword ptr [esi + 018h]
push 040800000h
push 0BCh
push 0
push ecx
jmp short loc_630684
loc_630674:
mov edx, dword ptr [esi + 018h]
push 040800000h
push 0BBh
push 0
push edx
loc_630684:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_63068c:
push 037h
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
and byte ptr [ebp + 0Ch], 0FEh
test byte ptr [esi + 046Ch], 1
jne short loc_6306ae
mov eax, dword ptr [esi + 046Ch]
shr eax, 1
test al, 1
je short loc_6306b3
loc_6306ae:
mov byte ptr [esp + 013h], 1
loc_6306b3:
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 071Ch]
add esp, 4
cmp ecx, esi
je short loc_6306e9
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_6306eb
push 1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 071Ch]
add esp, 4
cmp ecx, esi
jne short loc_6306eb
loc_6306e9:
mov bl, 1
loc_6306eb:
test byte ptr [ebp + 0Ch], 2
jne short loc_630702
mov eax, dword ptr [esi + 0568h]
test eax, eax
jne short loc_630702
test bl, bl
jne short loc_630702
and dword ptr [esi + 01Ch], edi
loc_630702:
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov dword ptr [esi + 0540h], 0
mov eax, dword ptr [ecx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
mov ecx, esi
mov byte ptr [esi + 0718h], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_630761
push 0C47A0000h
push 0
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponAnimsEif
mov ecx, esi
call near ptr _ZN4CPed26CreateDeadPedWeaponPickupsEv
mov ecx, esi
call near ptr _ZN4CPed18CreateDeadPedMoneyEv
loc_630761:
mov edx, dword ptr [ebp + 8]
xor eax, eax
mov al, byte ptr [ebp + 0Ch]
shr al, 1
push edx
lea ecx, [esp + 02Ch]
and eax, 0FFFFFF01h
push eax
push esi
call near ptr CEventDeadPed__ctor
lea ecx, [esp + 028h]
push 0
push ecx
mov dword ptr [esp + 058h], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
push esi
call near ptr sub_56cf20
mov ecx, eax
call near ptr sub_56ce80
lea ecx, [esp + 028h]
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr CEventDeadPed__dtor
loc_6307b5:
mov al, byte ptr [ebp + 0Ch]
test al, 1
jne short loc_6307f0
test al, 2
je short loc_6307f0
test byte ptr [esi + 046Ch], 1
je short loc_6307f0
and dword ptr [esi + 01Ch], edi
mov cl, byte ptr [ebp + 0Ch]
push 041000000h
and cl, 0FDh
push 027h
mov byte ptr [ebp + 0Ch], cl
mov edx, dword ptr [esi + 018h]
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
and byte ptr [eax + 02Eh], 0F7h
jmp short loc_630858
loc_6307f0:
test byte ptr [esi + 01Ch], 1
je short loc_63084c
test al, 2
jne short loc_63084c
test byte ptr [esi + 046Ch], 1
je short loc_63084c
mov eax, dword ptr [esi + 0568h]
test eax, eax
jne short loc_63084c
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 071Ch]
add esp, 4
cmp ecx, esi
je short loc_63084c
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_630843
push 1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 071Ch]
add esp, 4
cmp ecx, esi
je short loc_63084c
loc_630843:
test bl, bl
jne short loc_63084c
and dword ptr [esi + 01Ch], edi
jmp short loc_630858
loc_63084c:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_630932
loc_630858:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 0580h]
fmul dword ptr [eax + 018h]
fld dword ptr [esi + 057Ch]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 0578h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 0580h]
fmul dword ptr [eax + 8]
fld dword ptr [esi + 057Ch]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 0578h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_6308c6
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6308d2
fstp st(0)
mov dword ptr [esp + 058h], 03F800000h
jmp short loc_6308d6
loc_6308c6:
fstp st(0)
mov dword ptr [esp + 058h], 0BF800000h
jmp short loc_6308d6
loc_6308d2:
fstp dword ptr [esp + 058h]
loc_6308d6:
fld dword ptr [esp + 058h]
call near ptr __CIasin
fstp dword ptr [esi + 0520h]
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
je short loc_630911
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_63091b
mov dword ptr [esp + 058h], 03F800000h
jmp short loc_630923
loc_630911:
mov dword ptr [esp + 058h], 0BF800000h
jmp short loc_630923
loc_63091b:
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 058h], eax
loc_630923:
fld dword ptr [esp + 058h]
call near ptr __CIasin
fstp dword ptr [esi + 0518h]
loc_630932:
mov ecx, esi
call near ptr _ZN4CPed23DeadPedMakesTyresBloodyEv
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je near ptr loc_630eb2
mov ecx, dword ptr [esp + 014h]
test byte ptr [ecx + 0Ch], 2
jne near ptr loc_630eb2
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, ecx
sub eax, dword ptr [edx + 8]
cmp eax, 07D0h
mov dword ptr [esp + 058h], eax
jae short loc_630971
fld dword ptr ds:[fZero]
jmp short loc_63099d
loc_630971:
cmp eax, 01B58h
jbe short loc_630980
fld dword ptr ds:[unk_85b900]
jmp short loc_63099d
loc_630980:
add eax, 0FFFFF830h
test eax, eax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
jge short loc_630997
fadd dword ptr ds:[unk_858c54]
loc_630997:
fmul dword ptr ds:[unk_86decc]
loc_63099d:
mov eax, dword ptr [esi + 047Ch]
add eax, 0130h
lea edi, [eax + 8]
mov dword ptr [esp + 018h], 2
mov ebp, 0C8h
mov ebx, 010000000h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6309c0:
mov ecx, dword ptr [edi - 8]
test ecx, ecx
je short loc_630a2a
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6309d4
lea edx, [esi + 4]
loc_6309d4:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6309e0
add eax, 030h
jmp short loc_6309e3
loc_6309e0:
lea eax, [ecx + 4]
loc_6309e3:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630a2a
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630a2a:
mov ecx, dword ptr [edi - 4]
test ecx, ecx
je short loc_630a94
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630a3e
lea edx, [esi + 4]
loc_630a3e:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630a4a
add eax, 030h
jmp short loc_630a4d
loc_630a4a:
lea eax, [ecx + 4]
loc_630a4d:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630a94
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630a94:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_630afd
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630aa7
lea edx, [esi + 4]
loc_630aa7:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630ab3
add eax, 030h
jmp short loc_630ab6
loc_630ab3:
lea eax, [ecx + 4]
loc_630ab6:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630afd
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630afd:
mov ecx, dword ptr [edi + 4]
test ecx, ecx
je short loc_630b67
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630b11
lea edx, [esi + 4]
loc_630b11:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630b1d
add eax, 030h
jmp short loc_630b20
loc_630b1d:
lea eax, [ecx + 4]
loc_630b20:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630b67
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630b67:
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je short loc_630bd1
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630b7b
lea edx, [esi + 4]
loc_630b7b:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630b87
add eax, 030h
jmp short loc_630b8a
loc_630b87:
lea eax, [ecx + 4]
loc_630b8a:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630bd1
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630bd1:
mov ecx, dword ptr [edi + 0Ch]
test ecx, ecx
je short loc_630c3b
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630be5
lea edx, [esi + 4]
loc_630be5:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630bf1
add eax, 030h
jmp short loc_630bf4
loc_630bf1:
lea eax, [ecx + 4]
loc_630bf4:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630c3b
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630c3b:
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_630ca5
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630c4f
lea edx, [esi + 4]
loc_630c4f:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630c5b
add eax, 030h
jmp short loc_630c5e
loc_630c5b:
lea eax, [ecx + 4]
loc_630c5e:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630ca5
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630ca5:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_630d0f
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_630cb9
lea edx, [esi + 4]
loc_630cb9:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_630cc5
add eax, 030h
jmp short loc_630cc8
loc_630cc5:
lea eax, [ecx + 4]
loc_630cc8:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_630d0f
mov eax, dword ptr [ecx + 046Ch]
or eax, ebx
mov dword ptr [ecx + 0750h], ebp
mov dword ptr [ecx + 046Ch], eax
loc_630d0f:
mov eax, dword ptr [esp + 018h]
add edi, 020h
dec eax
mov dword ptr [esp + 018h], eax
jne near ptr loc_6309c0
mov eax, dword ptr [esp + 058h]
fstp st(0)
cmp eax, 07D0h
jbe near ptr loc_630eb2
mov eax, dword ptr [esp + 014h]
mov cl, byte ptr [eax + 0Ch]
mov bl, 4
db 084h,0CBh ; test bl, cl
jne near ptr loc_630eb2
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_630d50
lea eax, [esi + 4]
loc_630d50:
mov edx, dword ptr [eax]
mov edi, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, 07D0h
sub eax, edi
cmp edx, eax
mov dword ptr [esp + 058h], edx
ja short loc_630de3
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_630dc6
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_630d90:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_630d9a
lea eax, [esi + 4]
loc_630d9a:
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push 0
push 0
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [edi + 8]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_630de3
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_630dcb
add eax, 030h
jmp short loc_630dce
loc_630dc6:
lea edx, [ecx + 030h]
jmp short loc_630d90
loc_630dcb:
lea eax, [esi + 4]
loc_630dce:
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_630de3
mov eax, dword ptr [esp + 014h]
or byte ptr [eax + 0Ch], bl
loc_630de3:
mov edi, dword ptr [esp + 014h]
test byte ptr [edi + 0Ch], bl
jne near ptr loc_630eb2
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je near ptr loc_630eb2
mov eax, dword ptr [esp + 058h]
cmp eax, 01388h
jae short loc_630e6d
test eax, eax
mov dword ptr [esp + 058h], eax
fild dword ptr [esp + 058h]
jge short loc_630e1a
fadd dword ptr ds:[unk_858c54]
loc_630e1a:
fld dword ptr ds:[unk_86dec8]
push 0
push 0
fmul st(0), st(1)
push 042200000h
push 03F800000h
mov edx, dword ptr ds:[gpBloodPoolTex]
push 040800000h
push 0
push 0
push ebp
push 0FFh
push ecx
fstp dword ptr [esp]
push 0
push 0
fmul dword ptr ds:[unk_86decc]
push ecx
lea ecx, [esp + 050h]
add edi, 011h
fstp dword ptr [esp]
push ecx
push edx
push 1
push edi
call near ptr _ZN8CShadows17StoreStaticShadowEjhP9RwTextureP7CVectorffffshhhfffbf
add esp, 044h
jmp short loc_630eb2
loc_630e6d:
push 03F800000h
mov ecx, dword ptr ds:[gpBloodPoolTex]
push 09C40h
push 040800000h
push 0
push 0
push ebp
push 0FFh
push 0BF400001h
push 0
push 0
push 03F400001h
lea eax, [esp + 048h]
push eax
push ecx
push 1
call near ptr _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
mov al, byte ptr [edi + 0Ch]
add esp, 038h
or al, bl
mov byte ptr [edi + 0Ch], al
loc_630eb2:
mov edx, dword ptr [esp + 014h]
test byte ptr [edx + 0Ch], 2
je short loc_630ec5
and dword ptr [esi + 046Ch], 0FFFFFFFCh
jmp short loc_630efb
loc_630ec5:
or dword ptr [esi + 0528h], 8
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
add esi, 044h
mov dword ptr [esp + 020h], 0
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi], eax
mov dword ptr [esp + 024h], 0
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
loc_630efb:
mov ecx, dword ptr [esp + 048h]
pop edi
pop esi
pop ebp
xor al, al
pop ebx
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
