.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6432a0:near
extern unk_86e6a8:byte
public sub_6452c0
public loc_6452d1
public loc_6452d4
public loc_645316
public loc_645337
.text segment byte public use32 'CODE'
sub_6452c0:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6452d1
add eax, 030h
jmp short loc_6452d4
loc_6452d1:
lea eax, [esi + 4]
loc_6452d4:
fld dword ptr [eax]
fsub dword ptr [ecx + 024h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 028h]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_86e6a8]
fmul dword ptr ds:[unk_86e6a8]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_645316
xor al, al
pop esi
ret 4
loc_645316:
push edi
mov edi, dword ptr [esi + 047Ch]
push 010h
lea eax, [edi + 0130h]
push eax
push esi
call near ptr sub_6432a0
test al, al
je short loc_645337
pop edi
mov al, 1
pop esi
ret 4
loc_645337:
push 010h
add edi, 0E0h
push edi
push esi
call near ptr sub_6432a0
test al, al
pop edi
setne al
pop esi
ret 4
.text ends
end
