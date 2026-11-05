.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _RtQuatRotate:near
extern _radToDeg:byte
extern _twoPi:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_86c860:byte
extern unk_86c864:byte
extern unk_86c868:byte
extern unk_86c86c:byte
extern unk_8d232c:byte
extern unk_8d2354:byte
public sub_5fdf90
public loc_5fdfa3
public loc_5fdfb0
public loc_5fdfe1
public loc_5fdffe
public loc_5fe02e
public loc_5fe05a
public loc_5fe0a5
public loc_5fe0cf
.text segment byte public use32 'CODE'
sub_5fdf90:
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5fdfa3
lea esi, [ecx + 4]
loc_5fdfa3:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_5fdfb0
lea edx, [ecx + 4]
loc_5fdfb0:
mov eax, dword ptr [esp + 0Ch]
fld dword ptr [eax]
fsub dword ptr [edx]
fchs
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fpatan
fld dword ptr [ecx + 0558h]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_5fdfe1
fsub dword ptr ds:[_twoPi]
jmp short loc_5fdffe
loc_5fdfe1:
fld dword ptr [ecx + 0558h]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_5fdffe
fadd dword ptr ds:[_twoPi]
loc_5fdffe:
fsub dword ptr [ecx + 0558h]
fcom dword ptr ds:[unk_86c860]
fnstsw ax
test ah, 041h
jne short loc_5fe02e
fsub dword ptr ds:[unk_86c860]
fcom dword ptr ds:[unk_86c864]
fnstsw ax
test ah, 041h
jne short loc_5fe05a
fstp st(0)
fld dword ptr ds:[unk_86c864]
jmp short loc_5fe05a
loc_5fe02e:
fcom dword ptr ds:[unk_86c868]
fnstsw ax
test ah, 5
jp near ptr loc_5fe0cf
fsub dword ptr ds:[unk_86c868]
fcom dword ptr ds:[unk_86c86c]
fnstsw ax
test ah, 5
jp short loc_5fe05a
fstp st(0)
fld dword ptr ds:[unk_86c86c]
loc_5fe05a:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5fe0cf
mov al, byte ptr ds:[unk_8d2354]
test al, al
je short loc_5fe0a5
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr [ecx + 04CCh]
push 2
push ecx
mov ecx, dword ptr [eax + 010h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[_radToDeg]
fstp dword ptr [esp]
push offset unk_8d232c
push ecx
call near ptr _RtQuatRotate
fld dword ptr [esp + 01Ch]
add esp, 010h
loc_5fe0a5:
fmul dword ptr ds:[_radToDeg]
mov edx, dword ptr [edi]
mov eax, dword ptr [edx + 048Ch]
push 2
push ecx
mov ecx, dword ptr [eax + 010h]
fstp dword ptr [esp]
push offset unk_8d232c
push ecx
call near ptr _RtQuatRotate
add esp, 010h
pop edi
pop esi
ret 4
loc_5fe0cf:
pop edi
fstp st(0)
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
