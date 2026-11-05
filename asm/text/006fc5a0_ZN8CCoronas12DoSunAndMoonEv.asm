.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle13m_VectorToSunE:byte
extern _ZN10CTimeCycle20m_CurrentStoredValueE:byte
extern _ZN5CDraw12ms_fFarClipZE:byte
extern _ZN5CGame25CanSeeOutSideFromCurrAreaEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN8CCoronas10SunScreenXE:byte
extern _ZN8CCoronas10SunScreenYE:byte
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb:near
extern fZero:byte
extern gpCoronaTexture:byte
extern unk_858b44:byte
extern unk_858ef0:byte
extern unk_858ef4:byte
extern unk_872534:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b7c4d0:byte
extern unk_b7c4d2:byte
extern unk_b7c4d4:byte
extern unk_b7c4d6:byte
extern unk_b7c4d8:byte
extern unk_b7c4da:byte
extern unk_b7c4dc:byte
extern unk_b7ca58:byte
public _ZN8CCoronas12DoSunAndMoonEv
public loc_6fc600
public loc_6fc605
public loc_6fc745
public loc_6fc780
public loc_6fc794
.text segment byte public use32 'CODE'
_ZN8CCoronas12DoSunAndMoonEv:
sub esp, 020h
mov eax, dword ptr ds:[_ZN10CTimeCycle20m_CurrentStoredValueE]
fld dword ptr ds:[_ZN5CDraw12ms_fFarClipZE]
fmul dword ptr ds:[unk_858ef0]
lea eax, [eax + eax*2]
lea ecx, [eax*4 + _ZN10CTimeCycle13m_VectorToSunE]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 8], edx
fld dword ptr [esp + 8]
fmul st(0), st(1)
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
fstp dword ptr [esp + 8]
mov dword ptr [esp + 010h], ecx
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
je short loc_6fc600
add eax, 030h
jmp short loc_6fc605
loc_6fc600:
mov eax, offset unk_b6f02c
loc_6fc605:
fld dword ptr [esp + 8]
fadd dword ptr [eax]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 010h]
call near ptr _ZN5CGame25CanSeeOutSideFromCurrAreaEv
test al, al
je near ptr loc_6fc794
mov eax, dword ptr ds:[_ZN10CTimeCycle20m_CurrentStoredValueE]
lea edx, [eax + eax*2]
fld dword ptr [edx*4 + unk_b7ca58]
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 041h
jne near ptr loc_6fc745
push 0
fld dword ptr ds:[unk_b7c4dc]
push 0
fmul dword ptr ds:[unk_872534]
mov eax, dword ptr ds:[gpCoronaTexture]
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 0
push 0
push 0
push eax
push 0497423FEh
push ecx
xor edx, edx
mov dl, byte ptr ds:[unk_b7c4d4]
lea ecx, [esp + 040h]
xor eax, eax
mov al, byte ptr ds:[unk_b7c4d2]
fstp dword ptr [esp]
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_b7c4d0]
push 0FFh
push edx
push eax
push ecx
push 0
push 1
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb
mov eax, dword ptr ds:[_ZN10CTimeCycle20m_CurrentStoredValueE]
lea edx, [eax + eax*2]
fld dword ptr [edx*4 + unk_b7ca58]
add esp, 054h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6fc745
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_6fc745
push 0
fld dword ptr ds:[unk_b7c4dc]
push 0
fmul dword ptr ds:[unk_858b44]
mov eax, dword ptr ds:[gpCoronaTexture]
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 1
push 0
push 1
push eax
push 0497423FEh
push ecx
xor edx, edx
mov dl, byte ptr ds:[unk_b7c4da]
lea ecx, [esp + 040h]
xor eax, eax
mov al, byte ptr ds:[unk_b7c4d8]
fstp dword ptr [esp]
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_b7c4d6]
push 0FFh
push edx
push eax
push ecx
push 0
push 2
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb
add esp, 054h
loc_6fc745:
push 1
push 1
lea edx, [esp + 8]
push edx
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je short loc_6fc780
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[_ZN8CCoronas10SunScreenXE], eax
mov dword ptr ds:[_ZN8CCoronas10SunScreenYE], ecx
add esp, 020h
ret
loc_6fc780:
mov dword ptr ds:[_ZN8CCoronas10SunScreenYE], 049742400h
mov dword ptr ds:[_ZN8CCoronas10SunScreenXE], 049742400h
loc_6fc794:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
