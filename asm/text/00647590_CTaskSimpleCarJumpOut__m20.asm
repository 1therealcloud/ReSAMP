.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern sub_616920:near
public CTaskSimpleCarJumpOut__m20
public loc_6475c8
public loc_6475cb
public loc_64761e
public loc_647626
public loc_64763d
public loc_64764a
public loc_64766e
public loc_647678
.text segment byte public use32 'CODE'
CTaskSimpleCarJumpOut__m20:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov esi, ecx
je near ptr loc_647678
mov ecx, edi
call near ptr _ZN4CPed19SetPedPositionInCarEv
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_64766e
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6475c8
add eax, 030h
jmp short loc_6475cb
loc_6475c8:
lea eax, [edi + 4]
loc_6475cb:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 010h]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
lea edx, [esp + 8]
push edx
mov dword ptr [esp + 014h], eax
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ecx
call near ptr sub_616920
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0590h]
add esp, 4
cmp ecx, 9
mov dword ptr [esp + 018h], 03D8F5C29h
je short loc_64761e
cmp dword ptr [eax + 0594h], 2
jne short loc_647626
loc_64761e:
mov dword ptr [esp + 018h], 03E8A3D71h
loc_647626:
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_64766e
mov ax, word ptr [esi + 02Ch]
cmp ax, 0180h
je short loc_64763d
cmp ax, 0181h
jne short loc_64766e
loc_64763d:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_64764a
lea eax, [edi + 4]
loc_64764a:
fld dword ptr [esp + 010h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jne short loc_64766e
fld dword ptr [esi + 020h]
fdiv dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fsub dword ptr [ecx + 038h]
fmulp st(1), st(0)
fadd dword ptr [ecx + 038h]
fstp dword ptr [ecx + 038h]
loc_64766e:
pop edi
mov al, 1
pop esi
add esp, 0Ch
ret 4
loc_647678:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
