.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern fZero:byte
extern sub_423940:near
extern sub_429a70:near
public sub_42a630
public loc_42a679
public loc_42a68d
public loc_42a6c4
public loc_42a6d1
public loc_42a712
public loc_42a71a
public loc_42a71f
.text segment byte public use32 'CODE'
sub_42a630:
push esi
mov esi, dword ptr [esp + 8]
fld dword ptr [esi + 0954h]
push edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_42a679
push 1
sub esp, 0Ch
lea eax, [esi + 03ECh]
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 0954h]
push ecx
push esi
call near ptr sub_423940
add esp, 018h
pop edi
pop esi
ret
loc_42a679:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_42a712
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42a68d:
fld dword ptr [esi + 03F0h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 03ECh]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 014h]
add esp, 8
test eax, eax
lea edi, [eax + 030h]
jne short loc_42a71a
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_42a6c4:
test eax, eax
lea ecx, [eax + 030h]
jne short loc_42a71f
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42a6d1:
fld dword ptr [esi + 03F0h]
push 1
fsub dword ptr [eax + 4]
push ecx
fld dword ptr [esi + 03F0h]
fsub dword ptr [ecx + 4]
fmulp st(1), st(0)
fld dword ptr [esi + 03ECh]
fsub dword ptr [edx]
mov edx, dword ptr [esp + 014h]
fld dword ptr [esi + 03ECh]
fsub dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp]
push edx
push esi
call near ptr sub_429a70
add esp, 010h
pop edi
pop esi
ret
loc_42a712:
add eax, 030h
jmp near ptr loc_42a68d
loc_42a71a:
lea edx, [eax + 030h]
jmp short loc_42a6c4
loc_42a71f:
add eax, 030h
jmp short loc_42a6d1
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
