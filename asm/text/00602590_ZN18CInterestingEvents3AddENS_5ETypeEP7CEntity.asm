.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CVector15NormaliseAndMagEv:near
extern fZero:byte
extern unk_b6f081:byte
extern unk_b6f338:byte
public _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
public loc_602609
public loc_60260c
public loc_60267c
public loc_6026a2
public loc_6026a5
public loc_6026dc
public loc_6026f3
public loc_602758
public loc_60278b
public loc_602795
public loc_6027e0
public loc_602814
public loc_602820
public loc_602833
public loc_602840
public loc_602850
public loc_60288c
public loc_602893
public loc_602896
.text segment byte public use32 'CODE'
_ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:
sub esp, 02Ch
push esi
mov esi, ecx
test byte ptr [esi + 012Ch], 1
je near ptr loc_602896
push ebx
mov ebx, dword ptr [esp + 03Ch]
test ebx, ebx
push ebp
push edi
je near ptr loc_602893
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
add eax, offset unk_b6f338
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esi + 0130h]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
cmp ecx, eax
mov dword ptr [esp + 01Ch], edx
je near ptr loc_6026dc
push -1
mov dword ptr [esi + 0130h], eax
call near ptr _Z13FindPlayerPedi
mov ebp, eax
mov eax, dword ptr [ebp + 014h]
add esp, 4
test eax, eax
je short loc_602609
add eax, 030h
jmp short loc_60260c
loc_602609:
lea eax, [ebp + 4]
loc_60260c:
fld dword ptr [eax]
lea edi, [esi + 0148h]
fsub dword ptr [esp + 018h]
mov ecx, edi
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 028h]
fsub dword ptr [esp + 020h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov dword ptr [esi + 0150h], 0
call near ptr _ZN7CVector15NormaliseAndMagEv
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_60267c
mov eax, dword ptr [ebp + 014h]
add eax, 010h
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_60267c:
fld dword ptr [esi + 0138h]
mov eax, dword ptr [ebp + 014h]
test eax, eax
fld st(0)
fmul dword ptr [edi]
fstp dword ptr [esp + 030h]
fld st(0)
fmul dword ptr [edi + 4]
fstp dword ptr [esp + 034h]
fmul dword ptr [edi + 8]
je short loc_6026a2
lea ebp, [eax + 030h]
jmp short loc_6026a5
loc_6026a2:
add ebp, 4
loc_6026a5:
fld dword ptr [esp + 030h]
lea ecx, [esi + 013Ch]
fadd dword ptr [ebp]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fadd dword ptr [ebp + 4]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fadd dword ptr [ebp + 8]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
loc_6026dc:
fld dword ptr [esi + 0138h]
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
fld st(0)
fmulp st(1), st(0)
lea eax, [ecx + 030h]
jne short loc_6026f3
lea eax, [ebx + 4]
loc_6026f3:
fld dword ptr [esi + 013Ch]
fsub dword ptr [eax]
fld dword ptr [esi + 0140h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp st(3)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_602893
test byte ptr [esi + 012Ch], 2
je short loc_60278b
test ecx, ecx
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 014Ch]
lea eax, [ecx + 030h]
fld dword ptr [esp + 020h]
fmul dword ptr [esi + 0150h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esi + 0148h]
faddp st(1), st(0)
fchs
jne short loc_602758
lea eax, [ebx + 4]
loc_602758:
fld dword ptr [esi + 0150h]
fmul dword ptr [eax + 8]
fld dword ptr [esi + 014Ch]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 0148h]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd st(0), st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 5
jnp near ptr loc_602893
loc_60278b:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_602795
lea eax, [ebx + 4]
loc_602795:
push 0
push 1
push 0
push 0
push 0
push 0
push 1
push eax
lea eax, [esp + 038h]
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je near ptr loc_602893
mov eax, dword ptr [esp + 040h]
movzx ecx, byte ptr [eax + esi*1 + 060h]
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 014h], ecx
cmp ebp, dword ptr [esi + eax*4 + 0B8h]
seta byte ptr [esp + 013h]
xor ecx, ecx
mov edi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6027e0:
movsx eax, byte ptr [esi + 0154h]
cmp eax, ecx
mov eax, dword ptr [edi]
movzx ebx, word ptr [esi + eax*2 + 07Eh]
sete dl
add ebx, dword ptr [edi + 4]
cmp ebp, ebx
seta bl
cmp dword ptr [edi + 8], 0
je short loc_602833
test eax, eax
je short loc_602840
movzx eax, byte ptr [eax + esi*1 + 060h]
cmp dword ptr [esp + 014h], eax
jge short loc_602814
test bl, bl
je short loc_602820
loc_602814:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_602820
test dl, dl
je short loc_602840
loc_602820:
inc ecx
add edi, 0Ch
cmp ecx, 8
jl short loc_6027e0
pop edi
pop ebp
pop ebx
pop esi
add esp, 02Ch
ret 8
loc_602833:
mov dword ptr [edi], 0
mov dword ptr [edi + 8], 0
loc_602840:
mov ecx, dword ptr [edi + 8]
test ecx, ecx
lea ebx, [edi + 8]
je short loc_602850
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_602850:
mov ecx, dword ptr [esp + 040h]
mov dword ptr [edi], ecx
mov ecx, dword ptr [esp + 044h]
push ebx
mov dword ptr [ebx], ecx
mov dword ptr [edi + 4], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
test byte ptr [esi + 012Ch], 8
mov eax, dword ptr [esp + 040h]
je short loc_60288c
movzx edx, word ptr [esi + eax*2 + 07Eh]
pop edi
shr edx, 1
add edx, ebp
pop ebp
pop ebx
mov dword ptr [esi + eax*4 + 0B8h], edx
pop esi
add esp, 02Ch
ret 8
loc_60288c:
mov dword ptr [esi + eax*4 + 0B8h], ebp
loc_602893:
pop edi
pop ebp
pop ebx
loc_602896:
pop esi
add esp, 02Ch
ret 8
db 090h,090h,090h
.text ends
end
