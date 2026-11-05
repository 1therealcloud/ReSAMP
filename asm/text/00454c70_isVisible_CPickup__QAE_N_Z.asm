.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858c48:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public ?isVisible@CPickup@@QAE_N@Z
public loc_454ca9
public loc_454cae
public loc_454cdd
.text segment byte public use32 'CODE'
?isVisible@CPickup@@QAE_N@Z:
sub esp, 010h
movsx eax, word ptr [ecx + 010h]
movsx ecx, word ptr [ecx + 012h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fmul dword ptr ds:[unk_858c48]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 8]
je short loc_454ca9
add eax, 030h
jmp short loc_454cae
loc_454ca9:
mov eax, offset unk_b6f02c
loc_454cae:
fsubr dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp short loc_454cdd
mov eax, 1
add esp, 010h
ret
loc_454cdd:
xor eax, eax
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
