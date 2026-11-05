.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _printf:near
extern aDMaxV3_2fUpAt3_:byte
extern fOne:byte
extern unk_c1cb54:byte
public _ZN13cTransmission17DisplayGearRatiosEv
public loc_6d05a0
.text segment byte public use32 'CODE'
_ZN13cTransmission17DisplayGearRatiosEv:
push esi
push edi
xor edi, edi
lea esi, [ecx + 4]
jmp short loc_6d05a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6d05a0:
fld dword ptr ds:[fOne]
sub esp, 018h
fdiv dword ptr ds:[unk_c1cb54]
fld st(0)
fmul dword ptr [esi + 4]
fstp qword ptr [esp + 010h]
fld st(0)
fmul dword ptr [esi]
fstp qword ptr [esp + 8]
fmul dword ptr [esi - 4]
fstp qword ptr [esp]
push edi
push offset aDMaxV3_2fUpAt3_
call near ptr _printf
add esp, 020h
inc edi
add esi, 0Ch
cmp edi, 6
jl short loc_6d05a0
pop edi
pop esi
ret
.text ends
end
