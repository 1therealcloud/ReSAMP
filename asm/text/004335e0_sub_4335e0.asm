.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_433280:near
extern unk_858b34:byte
extern unk_858fe8:byte
extern unk_859020:byte
public sub_4335e0
public loc_43360f
public loc_433611
public loc_433673
public loc_433680
public loc_4336c3
public loc_4336c6
public loc_4336cb
.text segment byte public use32 'CODE'
sub_4335e0:
fld dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[unk_859020]
fnstsw ax
test ah, 041h
jne short loc_43360f
fdivr dword ptr ds:[unk_859020]
fld st(0)
fmulp st(2), st(0)
fmulp st(2), st(0)
jmp short loc_433611
loc_43360f:
fstp st(0)
loc_433611:
fmul dword ptr ds:[unk_858b34]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
fadd dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
push edi
fstp dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b34]
push ecx
push edx
mov edx, dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
push eax
mov byte ptr [esi + 03B9h], 2
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
push ecx
push edx
push 0
push esi
call near ptr sub_433280
mov eax, dword ptr [esi + 014h]
add esp, 020h
test eax, eax
lea edi, [eax + 030h]
jne short loc_4336c6
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_433673:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_4336cb
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_433680:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 020h]
fsub dword ptr [ecx + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [edi]
fld dword ptr [esp + 01Ch]
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_4336c3
cmp byte ptr [esi + 03BAh], 012h
setne al
dec al
and al, 0Dh
add al, 6
mov byte ptr [esi + 03BAh], al
loc_4336c3:
pop edi
pop esi
ret
loc_4336c6:
lea edx, [eax + 030h]
jmp short loc_433673
loc_4336cb:
add eax, 030h
jmp short loc_433680
.text ends
end
