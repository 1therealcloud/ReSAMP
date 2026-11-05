.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871d4c:byte
extern unk_871d50:byte
extern unk_8d3490:byte
extern unk_c1cb30:byte
extern unk_c1cb34:byte
public _ZN13cTransmission14InitGearRatiosEv
public loc_6d04b0
public loc_6d0505
public loc_6d050b
public loc_6d0518
.text segment byte public use32 'CODE'
_ZN13cTransmission14InitGearRatiosEv:
sub esp, 010h
mov edx, ecx
push edi
xor eax, eax
mov ecx, 012h
mov edi, edx
rep stosd
mov al, byte ptr [edx + 04Ah]
movzx ecx, al
mov dword ptr [esp + 8], ecx
mov cl, 1
db 03Ah,0C1h ; cmp al, cl
fild dword ptr [esp + 8]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_8d3490]
fmul dword ptr [edx + 058h]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 8]
fld dword ptr [edx + 058h]
fsub dword ptr [esp + 8]
fstp dword ptr [esp + 010h]
jb short loc_6d0518
push ebx
push esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d04b0:
movzx eax, cl
mov dword ptr [esp + 014h], eax
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
fild dword ptr [esp + 014h]
mov edi, eax
lea esi, [eax - 0Ch]
mov dword ptr ds:[unk_c1cb34], edi
fmul dword ptr [esp + 018h]
mov dword ptr ds:[unk_c1cb30], esi
fmul dword ptr [esp + 0Ch]
fadd dword ptr [esp + 010h]
fst dword ptr [edi]
mov bl, byte ptr [edx + 04Ah]
db 03Ah,0CBh ; cmp cl, bl
fsub dword ptr [esi]
jae short loc_6d0505
fld dword ptr ds:[unk_871d4c]
fmul st(0), st(1)
fadd dword ptr [esi]
fstp dword ptr [eax + 014h]
fld dword ptr ds:[unk_871d50]
fmul st(0), st(1)
fadd dword ptr [esi]
fstp dword ptr [edi + 4]
jmp short loc_6d050b
loc_6d0505:
mov eax, dword ptr [edx + 058h]
mov dword ptr [edi + 4], eax
loc_6d050b:
mov al, byte ptr [edx + 04Ah]
fstp st(0)
inc cl
db 03Ah,0C8h ; cmp cl, al
jbe short loc_6d04b0
pop esi
pop ebx
loc_6d0518:
mov ecx, dword ptr [edx + 060h]
mov eax, 0BC23D70Ah
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 014h], eax
pop edi
add esp, 010h
ret
.text ends
end
