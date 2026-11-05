.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_6787D0:near
extern fZero:byte
extern sub_6787a0:near
extern sub_68cf80:near
extern sub_6d1e20:near
extern unk_858ca0:byte
extern unk_87097c:byte
public CTaskComplexArrestPed__m20
public loc_690249
public loc_690294
public loc_6902ad
public loc_6902c8
public loc_6902fe
public loc_690331
public loc_690392
public loc_6903c5
public loc_690422
public loc_690437
public loc_690478
public loc_690487
public loc_690491
public loc_6904de
public loc_6904ed
public loc_6904f0
public loc_69053c
public loc_690548
public loc_690560
public loc_69056a
public loc_69059b
public loc_6905b7
public loc_6905e9
public loc_690626
public loc_690635
public loc_690638
public loc_690680
public loc_690698
public loc_6906c2
public loc_6906c4
public loc_6906e3
public loc_6906e4
public loc_6906f2
public loc_690700
public loc_690714
.text segment byte public use32 'CODE'
CTaskComplexArrestPed__m20:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
push edi
xor edi, edi
test eax, eax
jne short loc_690249
mov eax, dword ptr [esp + 018h]
push eax
push 0516h
call near ptr sub_68cf80
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690249:
test byte ptr [eax + 0474h], 040h
je short loc_6902c8
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 044Ch
je short loc_6902c8
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Bh
jne short loc_6902ad
mov ecx, dword ptr [esi + 8]
test byte ptr [ecx + 048h], 4
mov ecx, esi
je short loc_690294
mov edx, dword ptr [esp + 018h]
push edx
push 044Ch
call near ptr sub_68cf80
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690294:
mov eax, dword ptr [esp + 018h]
push eax
push 038Bh
call near ptr sub_68cf80
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6902ad:
mov ecx, dword ptr [esp + 018h]
push ecx
push 038Bh
mov ecx, esi
call near ptr sub_68cf80
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6902c8:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push ebx
call dword ptr [edx + 010h]
cmp eax, 038Bh
db 0Fh,08Fh,08Eh,02h,00h,00h ; jg 0x69056a
db 0Fh,084h,0AFh,01h,00h,00h ; je 0x690491
sub eax, 02BFh
cmp eax, 07Eh
db 0Fh,087h,02h,04h,00h,00h ; ja 0x6906f2
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x690714]
dd offset loc_690714
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x690700]
dd offset loc_690700
loc_6902fe:
mov ecx, dword ptr [esi + 8]
mov al, byte ptr [ecx + 010h]
mov edi, dword ptr [esp + 01Ch]
mov bl, 2
db 084h,0C3h ; test bl, al
je short loc_690331
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + 058Ch]
test ecx, ecx
je short loc_690331
push edi
call near ptr sub_6d1e20
test al, al
jne short loc_690331
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 058Ch]
mov dword ptr [esi + 020h], ecx
loc_690331:
mov ecx, dword ptr [esi + 010h]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_690548
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_6906e3
mov edx, dword ptr [esi + 8]
test byte ptr [edx + 010h], bl
jne near ptr loc_6906e3
mov eax, dword ptr [eax + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
mov ecx, esi
push edi
je near ptr loc_690422
push 03E8h
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690392:
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 010h]
mov edi, dword ptr [esp + 01Ch]
mov bl, 2
db 084h,0CBh ; test bl, cl
je short loc_6903c5
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + 058Ch]
test ecx, ecx
je short loc_6903c5
push edi
call near ptr sub_6d1e20
test al, al
jne short loc_6903c5
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + 058Ch]
mov dword ptr [esi + 020h], eax
loc_6903c5:
mov ecx, dword ptr [esi + 010h]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_690548
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_6906e3
mov ecx, dword ptr [esi + 8]
test byte ptr [ecx + 010h], bl
jne near ptr loc_6906e3
mov eax, dword ptr [eax + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
mov ecx, esi
push edi
je short loc_690422
push 03E8h
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690422:
push 044Ch
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690437:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + 047Ch]
push 0D0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ebx, eax
test ebx, ebx
je short loc_690487
mov ecx, ebx
call near ptr dummy_6787D0
test al, al
je short loc_690487
mov eax, dword ptr [esi + 8]
test byte ptr [eax + 010h], 4
jne short loc_690487
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_690478
lea edx, [edi + 4]
loc_690478:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6904ed
lea eax, [ecx + 030h]
jmp short loc_6904f0
loc_690487:
mov ecx, dword ptr [esp + 01Ch]
push ecx
jmp near ptr loc_6906e4
loc_690491:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 047Ch]
push 0D0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ebx, eax
test ebx, ebx
je near ptr loc_690560
mov ecx, ebx
call near ptr dummy_6787D0
test al, al
je near ptr loc_690560
mov ecx, dword ptr [esi + 8]
test byte ptr [ecx + 048h], 4
je near ptr loc_690560
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6904de
lea edx, [edi + 4]
loc_6904de:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6904ed
lea eax, [ecx + 030h]
jmp short loc_6904f0
loc_6904ed:
add eax, 4
loc_6904f0:
push edx
push eax
lea ecx, [esp + 014h]
call near ptr CVector__OperatorMinus
fld dword ptr [esp + 014h]
fabs
mov dword ptr [esp + 014h], 0
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je near ptr loc_6906e3
lea ecx, [esp + 0Ch]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_87097c]
fmul dword ptr ds:[unk_87097c]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_6906e3
loc_69053c:
push 0186A0h
mov ecx, ebx
call near ptr sub_6787a0
loc_690548:
push edi
push 044Ch
mov ecx, esi
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690560:
mov edx, dword ptr [esp + 01Ch]
push edx
jmp near ptr loc_6906e4
loc_69056a:
sub eax, 03E8h
je short loc_6905b7
sub eax, 3
je short loc_69059b
sub eax, 061h
jne near ptr loc_6906f2
mov eax, dword ptr [esp + 01Ch]
push eax
push 0516h
mov ecx, esi
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_69059b:
mov ecx, dword ptr [esp + 01Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6905b7:
mov ecx, dword ptr [esi + 010h]
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6905e9
mov edx, dword ptr [esp + 01Ch]
push edx
push 044Ch
mov ecx, esi
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6905e9:
mov eax, dword ptr [ecx + 047Ch]
push 0D0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ebx, eax
test ebx, ebx
je near ptr loc_690698
mov ecx, ebx
call near ptr dummy_6787D0
test al, al
je near ptr loc_690698
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_690626
lea edx, [edi + 4]
loc_690626:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_690635
lea eax, [ecx + 030h]
jmp short loc_690638
loc_690635:
add eax, 4
loc_690638:
push edx
push eax
lea ecx, [esp + 014h]
call near ptr CVector__OperatorMinus
fld dword ptr [esp + 014h]
fabs
mov dword ptr [esp + 014h], 0
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je short loc_690680
lea ecx, [esp + 0Ch]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_87097c]
fmul dword ptr ds:[unk_87097c]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_69053c
loc_690680:
push edi
push 038Bh
mov ecx, esi
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_690698:
mov edi, dword ptr [esp + 01Ch]
cmp dword ptr [edi + 0598h], 6
je short loc_6906e3
mov ecx, dword ptr [esi + 010h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6906e3
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 0480h]
test eax, eax
je short loc_6906c2
mov eax, dword ptr [eax]
jmp short loc_6906c4
loc_6906c2:
xor eax, eax
loc_6906c4:
mov cl, byte ptr [eax + 018h]
test cl, cl
jbe short loc_6906e3
push edi
push 0516h
mov ecx, esi
call near ptr sub_68cf80
pop ebx
mov edi, eax
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6906e3:
push edi
loc_6906e4:
push 03E8h
mov ecx, esi
call near ptr sub_68cf80
mov edi, eax
loc_6906f2:
pop ebx
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_690700:
dd offset loc_690437
dd offset loc_6902fe
dd offset loc_690392
dd offset loc_690560
dd offset loc_6906f2
loc_690714:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,01h,04h,04h,04h,04h,04h,02h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
