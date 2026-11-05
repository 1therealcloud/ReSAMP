.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GangsControlTheStreets:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation10ms_nNumCopE:byte
extern _ZN11CPopulation11ms_nNumGangE:byte
extern _ZN11CPopulation14ms_nNumCivMaleE:byte
extern _ZN11CPopulation14ms_nNumDealersE:byte
extern _ZN11CPopulation16bInPoliceStationE:byte
extern _ZN11CPopulation16ms_nNumCivFemaleE:byte
extern _ZN11CPopulation20ChooseGangOccupationEi:near
extern _ZN11CPopulation23m_bDontCreateRandomCopsE:byte
extern _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc:near
extern _ZN11CPopulation30m_bDontCreateRandomGangMembersE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN9CGangWars22GangWarFightingGoingOnEv:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZN9CPopCycle25PickGangToCreateMembersOfEv:near
extern __ftol2:near
extern _rand:near
extern dummy_610F40:near
extern fZero:byte
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858c7c:byte
extern unk_858ca0:byte
extern unk_8d2690:byte
extern unk_8e4cd0:byte
extern unk_c0bc40:byte
extern unk_c0bc44:byte
extern unk_c0bc48:byte
extern unk_c0e978:byte
extern unk_c0ec40:byte
extern unk_c0ec44:byte
extern unk_c0ec48:byte
extern unk_c0ec4c:byte
extern unk_c0ec50:byte
extern unk_c0ec54:byte
extern unk_c0ec58:byte
extern unk_c0ec5c:byte
extern unk_c0ec60:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public _ZN9CPopCycle14FindNewPedTypeEP8ePedTypePibb
public loc_60fbe2
public loc_60fc2e
public loc_60fc99
public loc_60fcaa
public loc_60fcb2
public loc_60fcd3
public loc_60fce4
public loc_60fcec
public loc_60fd04
public loc_60fd4b
public loc_60fd77
public loc_60fda3
public loc_60fdcf
public loc_60fde0
public loc_60fdf1
public loc_60fe06
public loc_60fe0a
public loc_60fe2a
public loc_60fe30
public loc_60fe34
public loc_60fe54
public loc_60fe58
public loc_60fe78
public loc_60fe7e
public loc_60fe84
public loc_60fe88
public loc_60fec4
public loc_60fee7
public loc_60fefd
public loc_60ff0a
public loc_60ff38
public loc_60ff4e
public loc_60ff56
public loc_60ff58
public loc_60ff62
public loc_60ff86
public loc_60ffc1
.text segment byte public use32 'CODE'
_ZN9CPopCycle14FindNewPedTypeEP8ePedTypePibb:
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
sub esp, 014h
test eax, eax
jne short loc_60fbe2
xor al, al
add esp, 014h
ret
loc_60fbe2:
mov al, byte ptr ds:[_ZN11CPopulation16bInPoliceStationE]
test al, al
je short loc_60fc2e
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 046h
jge short loc_60fc2e
mov eax, dword ptr [esp + 018h]
mov dword ptr [eax], 6
call near ptr dummy_610F40
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], eax
mov al, 1
add esp, 014h
ret
loc_60fc2e:
fild dword ptr ds:[_ZN11CPopulation14ms_nNumDealersE]
mov al, byte ptr ds:[GangsControlTheStreets]
test al, al
fsubr dword ptr ds:[unk_c0e978]
fstp dword ptr [esp + 4]
fild dword ptr ds:[_ZN11CPopulation11ms_nNumGangE]
fiadd dword ptr ds:[unk_c0ec40]
fiadd dword ptr ds:[unk_c0ec44]
fiadd dword ptr ds:[unk_c0ec48]
fiadd dword ptr ds:[unk_c0ec4c]
fiadd dword ptr ds:[unk_c0ec50]
fiadd dword ptr ds:[unk_c0ec54]
fiadd dword ptr ds:[unk_c0ec58]
fiadd dword ptr ds:[unk_c0ec5c]
fiadd dword ptr ds:[unk_c0ec60]
fld dword ptr ds:[unk_c0bc48]
fsub st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
je short loc_60fc99
db 0C7h,044h,024h,00h,00h,00h,048h,042h ; mov dword ptr [esp], 0x42480000
loc_60fc99:
mov al, byte ptr ds:[_ZN11CPopulation30m_bDontCreateRandomGangMembersE]
test al, al
jne short loc_60fcaa
mov al, byte ptr [esp + 020h]
test al, al
je short loc_60fcb2
loc_60fcaa:
db 0C7h,044h,024h,00h,00h,00h,020h,0C1h ; mov dword ptr [esp], 0xc1200000
loc_60fcb2:
fild dword ptr ds:[_ZN11CPopulation10ms_nNumCopE]
fsubr dword ptr ds:[unk_c0bc44]
fstp dword ptr [esp + 8]
call near ptr _ZN9CGangWars22GangWarFightingGoingOnEv
test al, al
je short loc_60fcd3
mov dword ptr [esp + 8], 0C1200000h
loc_60fcd3:
mov al, byte ptr ds:[_ZN11CPopulation23m_bDontCreateRandomCopsE]
test al, al
jne short loc_60fce4
mov al, byte ptr [esp + 024h]
test al, al
je short loc_60fcec
loc_60fce4:
mov dword ptr [esp + 8], 0C1200000h
loc_60fcec:
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test eax, eax
je short loc_60fd04
mov cl, byte ptr [eax + 0Fh]
test cl, cl
jns short loc_60fd04
mov dword ptr [esp + 8], 0C1200000h
loc_60fd04:
mov edx, dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE]
mov eax, dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE]
add eax, edx
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fsubr dword ptr ds:[unk_c0bc40]
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_60fd4b
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
loc_60fd4b:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_60fd77
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_60fd77:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_60fda3
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 4]
loc_60fda3:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_60fdcf
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
loc_60fdcf:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_60fde0
mov dword ptr [esp + 4], 0C1200000h
loc_60fde0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
mov edi, dword ptr [esp + 028h]
mov ebx, 1
loc_60fdf1:
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_60fe06
fld dword ptr [esp + 014h]
jmp short loc_60fe0a
loc_60fe06:
fld dword ptr [esp + 010h]
loc_60fe0a:
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_60fe30
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_60fe2a
fld dword ptr [esp + 014h]
jmp short loc_60fe34
loc_60fe2a:
fld dword ptr [esp + 010h]
jmp short loc_60fe34
loc_60fe30:
fld dword ptr [esp + 018h]
loc_60fe34:
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_60fe84
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_60fe54
fld dword ptr [esp + 014h]
jmp short loc_60fe58
loc_60fe54:
fld dword ptr [esp + 010h]
loc_60fe58:
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_60fe7e
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_60fe78
fld dword ptr [esp + 014h]
jmp short loc_60fe88
loc_60fe78:
fld dword ptr [esp + 010h]
jmp short loc_60fe88
loc_60fe7e:
fld dword ptr [esp + 018h]
jmp short loc_60fe88
loc_60fe84:
fld dword ptr [esp + 01Ch]
loc_60fe88:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_60ff56
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 044h
jp short loc_60ff0a
mov dword ptr [edi], 011h
fstp st(0)
mov dword ptr [esi], 0FFFFFFFFh
mov edx, dword ptr ds:[unk_8d2690]
xor ecx, ecx
cmp word ptr [edx*2 + unk_c0ecc0], cx
jle short loc_60fefd
loc_60fec4:
mov eax, edx
imul eax, eax, 015h
add eax, ecx
movzx eax, word ptr [eax*2 + unk_c0f358]
lea ebp, [eax + eax*4]
cmp byte ptr [ebp*4 + unk_8e4cd0], bl
jne short loc_60fee7
mov dword ptr [esi], eax
mov edx, dword ptr ds:[unk_8d2690]
loc_60fee7:
movsx eax, word ptr [edx*2 + unk_c0ecc0]
inc ecx
cmp ecx, eax
jl short loc_60fec4
cmp dword ptr [esi], 0
jge near ptr loc_60ffc1
loc_60fefd:
mov dword ptr [esp + 014h], 0
jmp near ptr loc_60fdf1
loc_60ff0a:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 044h
jp short loc_60ff62
fstp st(0)
call near ptr _ZN9CPopCycle25PickGangToCreateMembersOfEv
test eax, eax
mov dword ptr [edi], eax
je short loc_60ff4e
add eax, -7
push eax
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
add esp, 4
test eax, eax
mov dword ptr [esi], eax
jge near ptr loc_60ffc1
loc_60ff38:
mov al, byte ptr ds:[GangsControlTheStreets]
test al, al
jne short loc_60ff58
mov dword ptr [esp + 010h], 0
jmp near ptr loc_60fdf1
loc_60ff4e:
mov dword ptr [esi], 0FFFFFFFFh
jmp short loc_60ff38
loc_60ff56:
fstp st(0)
loc_60ff58:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 014h
ret
loc_60ff62:
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jp short loc_60ff86
fstp st(0)
mov dword ptr [edi], 6
call near ptr dummy_610F40
pop edi
mov dword ptr [esi], eax
pop esi
pop ebp
mov al, bl
pop ebx
add esp, 014h
ret
loc_60ff86:
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 044h
jp short loc_60ffc1
push 0
push 0
push ebx
push 0
push -1
push -1
push -1
push 0
push 0
call near ptr _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
add esp, 024h
test eax, eax
mov dword ptr [esi], eax
jl short loc_60ff58
cmp eax, 7
je short loc_60ff58
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 028h]
mov dword ptr [edi], edx
loc_60ffc1:
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end
