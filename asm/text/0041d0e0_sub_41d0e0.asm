.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CCarCtrl__JoinCarWithRoadSystemGotoCoors:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858ca0:byte
public sub_41d0e0
public loc_41d115
public loc_41d135
public loc_41d156
public loc_41d171
public loc_41d196
public loc_41d1a3
public loc_41d1bf
public loc_41d1cf
public loc_41d1dc
public loc_41d1fc
public loc_41d201
.text segment byte public use32 'CODE'
sub_41d0e0:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 03BAh]
cmp al, 0Ch
push edi
je short loc_41d156
cmp al, 0Dh
je short loc_41d156
mov al, byte ptr [esp + 018h]
mov byte ptr [esi + 03B9h], al
mov al, byte ptr [esp + 01Ch]
test al, al
mov byte ptr [esi + 03BBh], 0
je short loc_41d115
mov byte ptr [esi + 03D0h], 014h
loc_41d115:
mov al, byte ptr [esi + 036h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dl, al
and dl, 0F8h
cmp dl, 060h
mov dword ptr [esi + 03ACh], ecx
je short loc_41d135
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
loc_41d135:
mov edi, dword ptr [esp + 014h]
push 0
push 0
push edi
push esi
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
test al, al
setne al
add al, 0Ch
mov byte ptr [esi + 03BAh], al
jmp short loc_41d1bf
loc_41d156:
mov edi, dword ptr [esp + 014h]
fld dword ptr [edi]
fsub dword ptr [esi + 03ECh]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d171
fchs
loc_41d171:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je short loc_41d1a3
fld dword ptr [edi + 4]
fsub dword ptr [esi + 03F0h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d196
fchs
loc_41d196:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_41d1bf
loc_41d1a3:
mov ecx, edi
mov edx, dword ptr [ecx]
mov dword ptr [esi + 03ECh], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 03F0h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esi + 03F4h], ecx
loc_41d1bf:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_41d1fc
lea ebx, [esi + 4]
lea edx, [esi + 4]
loc_41d1cf:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_41d201
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_41d1dc:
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
loc_41d1fc:
lea edx, [eax + 030h]
jmp short loc_41d1cf
loc_41d201:
add eax, 030h
jmp short loc_41d1dc
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
