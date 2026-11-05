.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_71bc40:near
extern unk_85862c:byte
extern unk_858c24:byte
extern unk_858ca4:byte
public sub_71c1a0
public loc_71c1c0
public loc_71c253
public loc_71c296
public loc_71c2aa
.text segment byte public use32 'CODE'
sub_71c1a0:
mov edx, dword ptr [esp + 4]
mov al, byte ptr [edx + 01Ch]
sub esp, 018h
test al, 1
push esi
je near ptr loc_71c2aa
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_71c1c0
lea eax, [edx + 4]
loc_71c1c0:
fld dword ptr [eax]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 4]
fsub dword ptr [esp + 02Ch]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp short loc_71c296
test ecx, ecx
fdivr dword ptr ds:[unk_858c24]
lea eax, [ecx + 030h]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
jne short loc_71c253
lea eax, [edx + 4]
loc_71c253:
mov esi, dword ptr [eax]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 020h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 034h]
push 0461C4000h
push edx
mov dword ptr [ecx + 8], eax
call near ptr sub_71bc40
add esp, 024h
pop esi
add esp, 018h
ret
loc_71c296:
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 5
jp short loc_71c2aa
or dword ptr [edx + 0140h], 010h
loc_71c2aa:
pop esi
add esp, 018h
ret
db 090h
.text ends
end
