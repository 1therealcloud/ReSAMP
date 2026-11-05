.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _twoPi:byte
extern fZero:byte
extern unk_858fb8:byte
extern unk_859ab0:byte
public sub_5f13f0
public loc_5f1405
public loc_5f1437
public loc_5f1442
.text segment byte public use32 'CODE'
sub_5f13f0:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_5f1442
lea esi, [edx + 4]
lea ecx, [edx + 4]
loc_5f1405:
mov eax, dword ptr [esp + 0Ch]
fld dword ptr [eax]
fsub dword ptr [ecx]
fchs
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
pop esi
fpatan
fsub dword ptr [edx + 0558h]
fadd dword ptr ds:[unk_859ab0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5f1437
fadd dword ptr ds:[_twoPi]
loc_5f1437:
fmul dword ptr ds:[unk_858fb8]
jmp near ptr __ftol2
loc_5f1442:
lea ecx, [eax + 030h]
jmp short loc_5f1405
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
