.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN11CAutomobile9ProcessAIERj:near
extern _ZN8CTrailer14ScanForTowLinkEv:near
extern _twoPi:byte
extern unk_858b8c:byte
public _ZN8CTrailer9ProcessAIERj
public loc_6cf5cb
public loc_6cf5d9
public loc_6cf60f
public loc_6cf612
public loc_6cf625
public loc_6cf628
public loc_6cf658
public loc_6cf675
public loc_6cf688
public loc_6cf694
.text segment byte public use32 'CODE'
_ZN8CTrailer9ProcessAIERj:
mov eax, dword ptr [esp + 4]
push ebx
push esi
push eax
mov esi, ecx
call near ptr _ZN11CAutomobile9ProcessAIERj
mov cl, byte ptr [esi + 036h]
shr cl, 3
cmp cl, 4
mov bl, al
mov edx, 0C47A0000h
jne short loc_6cf5d9
fld dword ptr [esi + 09ECh]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_6cf5cb
cmp dword ptr [esi + 09ECh], edx
jne short loc_6cf5d9
loc_6cf5cb:
mov ecx, esi
call near ptr _ZN8CTrailer14ScanForTowLinkEv
pop esi
mov al, bl
pop ebx
ret 4
loc_6cf5d9:
cmp cl, 0Ah
jne near ptr loc_6cf694
mov eax, dword ptr [esi + 04C4h]
test eax, eax
je near ptr loc_6cf694
cmp dword ptr [esi + 09ECh], edx
jne near ptr loc_6cf688
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6cf60f
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_6cf612
loc_6cf60f:
fld dword ptr [eax + 010h]
loc_6cf612:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6cf625
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_6cf628
loc_6cf625:
fld dword ptr [esi + 010h]
loc_6cf628:
fld dword ptr ds:[_Pi]
fadd st(0), st(1)
fld st(2)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6cf658
fxch st(1)
mov al, bl
fsub dword ptr ds:[_twoPi]
fxch st(1)
fxch st(1)
fsub st(0), st(1)
fstp dword ptr [esi + 0494h]
pop esi
fstp st(0)
pop ebx
ret 4
loc_6cf658:
fld dword ptr ds:[_Pi]
fsubr st(0), st(1)
fld st(2)
fcompp
fnstsw ax
test ah, 5
jp short loc_6cf675
fxch st(1)
fadd dword ptr ds:[_twoPi]
fxch st(1)
loc_6cf675:
fxch st(1)
mov al, bl
fsub st(0), st(1)
fstp dword ptr [esi + 0494h]
pop esi
fstp st(0)
pop ebx
ret 4
loc_6cf688:
fld dword ptr [eax + 04A0h]
fstp dword ptr [esi + 04A0h]
loc_6cf694:
pop esi
mov al, bl
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
