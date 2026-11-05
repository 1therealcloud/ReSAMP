.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern unk_858cb4:byte
public _ZN9CGangWars18AttackWaveOvercomeEv
public loc_445b60
public loc_445bb1
public loc_445bed
public loc_445bff
public loc_445c18
public loc_445c23
.text segment byte public use32 'CODE'
_ZN9CGangWars18AttackWaveOvercomeEv:
sub esp, 014h
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
je near ptr loc_445c18
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 07C4h
loc_445b60:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js near ptr loc_445bff
mov ecx, dword ptr [ebx]
add ecx, ebp
je near ptr loc_445bff
mov eax, dword ptr [ecx + 0474h]
test ah, 010h
je short loc_445bff
mov edx, dword ptr [ecx + 0530h]
cmp edx, 037h
je short loc_445bed
cmp edx, 036h
je short loc_445bed
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 014h]
inc esi
test eax, eax
mov dword ptr [esp + 010h], esi
lea esi, [eax + 030h]
jne short loc_445bb1
lea esi, [ecx + 4]
loc_445bb1:
lea ecx, [esp + 018h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi]
fsub dword ptr [eax]
add esp, 8
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcomp dword ptr ds:[unk_858cb4]
fnstsw ax
test ah, 5
jp short loc_445bff
inc dword ptr [esp + 014h]
jmp short loc_445bff
loc_445bed:
and eax, 0FFFFEFFFh
push 1
mov dword ptr [ecx + 0474h], eax
call near ptr _ZN4CPed16SetCharCreatedByEh
loc_445bff:
test edi, edi
jne near ptr loc_445b60
cmp dword ptr [esp + 010h], 1
pop esi
pop ebp
jg short loc_445c23
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jne short loc_445c23
loc_445c18:
pop edi
mov eax, 1
pop ebx
add esp, 014h
ret
loc_445c23:
pop edi
xor eax, eax
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end
