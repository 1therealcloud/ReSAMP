.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _rand:near
extern sub_423000:near
extern sub_429520:near
extern sub_429600:near
extern unk_858b40:byte
extern unk_858c7c:byte
extern unk_858edc:byte
extern unk_858fd8:byte
public sub_429890
public loc_4298ca
public loc_4298cd
public loc_429909
public loc_4299bb
public loc_4299c3
public loc_4299cd
public loc_429a0e
public loc_429a13
public loc_429a16
public loc_429a4b
.text segment byte public use32 'CODE'
sub_429890:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esi + 041Ch]
fld dword ptr [edi + 044h]
mov eax, dword ptr [edi + 014h]
test eax, eax
fmul dword ptr ds:[unk_858b40]
fld dword ptr [edi + 048h]
fmul dword ptr ds:[unk_858b40]
fld dword ptr [edi + 04Ch]
fmul dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 01Ch]
je short loc_4298ca
add eax, 030h
jmp short loc_4298cd
loc_4298ca:
lea eax, [edi + 4]
loc_4298cd:
fxch st(1)
fadd dword ptr [eax]
fstp dword ptr [esp + 8]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr [eax + 8]
movsx eax, byte ptr [esi + 0425h]
dec eax
mov eax, dword ptr [esi + 014h]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 010h]
je near ptr loc_4299c3
test eax, eax
jne near ptr loc_4299bb
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_429909:
fld dword ptr [esp + 0Ch]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esi + 09B4h]
add esp, 8
mov dword ptr [esi + 09A8h], eax
call near ptr _rand
and eax, 03FFh
cmp eax, 01F4h
jne near ptr loc_429a4b
mov byte ptr [esi + 0425h], 1
call near ptr _rand
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858edc]
fadd dword ptr [esp + 8]
fsub dword ptr ds:[unk_858fd8]
fstp dword ptr [esi + 03ECh]
call near ptr _rand
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858edc]
fadd dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858fd8]
fstp dword ptr [esi + 03F0h]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esi + 03F4h]
jmp near ptr loc_429a4b
loc_4299bb:
add eax, 030h
jmp near ptr loc_429909
loc_4299c3:
test eax, eax
jne short loc_429a0e
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_4299cd:
fld dword ptr [esi + 03F0h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 03ECh]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esi + 09B4h]
mov ecx, dword ptr [esi + 03F4h]
add esp, 8
test eax, eax
mov dword ptr [esi + 09A8h], ecx
je short loc_429a13
add eax, 030h
jmp short loc_429a16
loc_429a0e:
add eax, 030h
jmp short loc_4299cd
loc_429a13:
lea eax, [esi + 4]
loc_429a16:
fld dword ptr [esi + 03ECh]
fsub dword ptr [eax]
fld dword ptr [esi + 03F0h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 5
jp short loc_429a4b
mov byte ptr [esi + 0425h], 0
loc_429a4b:
push esi
call near ptr sub_423000
push edi
push esi
call near ptr sub_429520
push edi
push esi
call near ptr sub_429600
add esp, 014h
pop edi
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
