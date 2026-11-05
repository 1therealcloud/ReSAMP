.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CCarCtrl__JoinCarWithRoadSystemGotoCoors:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858ca0:byte
public sub_41d210
public loc_41d245
public loc_41d265
public loc_41d298
public loc_41d2b3
public loc_41d2d8
public loc_41d2e5
public loc_41d301
public loc_41d311
public loc_41d31e
public loc_41d33e
public loc_41d343
.text segment byte public use32 'CODE'
sub_41d210:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 03BAh]
cmp al, 021h
push edi
je short loc_41d298
cmp al, 9
je short loc_41d298
mov al, byte ptr [esp + 018h]
mov byte ptr [esi + 03B9h], al
mov al, byte ptr [esp + 01Ch]
test al, al
mov byte ptr [esi + 03BBh], 0
je short loc_41d245
mov byte ptr [esi + 03D0h], 014h
loc_41d245:
mov al, byte ptr [esi + 036h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dl, al
and dl, 0F8h
cmp dl, 060h
mov dword ptr [esi + 03ACh], ecx
je short loc_41d265
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
loc_41d265:
mov edi, dword ptr [esp + 014h]
mov ecx, edi
mov edx, dword ptr [ecx]
lea eax, [esi + 03ECh]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
push 0
push 0
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
push edi
push esi
mov dword ptr [eax + 8], ecx
mov byte ptr [esi + 03BAh], 021h
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
jmp short loc_41d301
loc_41d298:
mov edi, dword ptr [esp + 014h]
fld dword ptr [edi]
fsub dword ptr [esi + 03ECh]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d2b3
fchs
loc_41d2b3:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je short loc_41d2e5
fld dword ptr [edi + 4]
fsub dword ptr [esi + 03F0h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d2d8
fchs
loc_41d2d8:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_41d301
loc_41d2e5:
mov edx, edi
mov eax, dword ptr [edx]
mov dword ptr [esi + 03ECh], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esi + 03F0h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 03F4h], edx
loc_41d301:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_41d33e
lea ebx, [esi + 4]
lea edx, [esi + 4]
loc_41d311:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_41d343
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_41d31e:
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [ecx + 4]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [edi]
fld dword ptr [ebx]
fsub dword ptr [edi]
pop edi
pop esi
fmulp st(1), st(0)
pop ebx
faddp st(1), st(0)
fsqrt
ret
loc_41d33e:
lea edx, [eax + 030h]
jmp short loc_41d311
loc_41d343:
add eax, 030h
jmp short loc_41d31e
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
