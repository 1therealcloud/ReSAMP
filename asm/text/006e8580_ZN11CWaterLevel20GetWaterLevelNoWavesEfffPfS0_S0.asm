.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel12m_aTrianglesE:byte
extern _ZN11CWaterLevel8m_aQuadsE:byte
extern __ftol2:near
extern _floor:near
extern sub_6e5bb0:near
extern sub_6e5e90:near
extern unk_858b44:byte
extern unk_858f44:byte
extern unk_c215f8:byte
extern unk_c215f9:byte
extern unk_c21b70:byte
public _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
public loc_6e860c
public loc_6e864d
public loc_6e868b
public loc_6e8692
public loc_6e8696
public loc_6e86c0
public loc_6e86f0
public loc_6e8713
public loc_6e871a
public loc_6e872b
public loc_6e8733
public loc_6e874b
public loc_6e8759
public loc_6e8764
.text segment byte public use32 'CODE'
_ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:
push ecx
fld dword ptr [esp + 8]
push ebx
fmul dword ptr ds:[unk_858f44]
push ebp
push esi
push edi
fadd dword ptr ds:[unk_858b44]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858f44]
mov esi, eax
fadd dword ptr ds:[unk_858b44]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test esi, esi
db 0Fh,08Ch,064h,01h,00h,00h ; jl 0x6e8733
cmp esi, 0Ch
db 0Fh,08Dh,05Bh,01h,00h,00h ; jge 0x6e8733
test eax, eax
db 0Fh,08Ch,053h,01h,00h,00h ; jl 0x6e8733
cmp eax, 0Ch
db 0Fh,08Dh,04Ah,01h,00h,00h ; jge 0x6e8733
lea ecx, [esi + esi*2]
lea edx, [eax + ecx*4]
movzx eax, word ptr [edx*2 + unk_c21b70]
mov ecx, eax
shr ecx, 0Eh
cmp ecx, 3
db 0Fh,087h,08Dh,00h,00h,00h ; ja 0x6e8692
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6e8764]
dd offset loc_6e8764
loc_6e860c:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 028h]
and eax, 03FFFh
push ecx
lea eax, [eax + eax*4]
push edx
lea ecx, [eax*2 + _ZN11CWaterLevel8m_aQuadsE]
push ecx
call near ptr sub_6e5bb0
add esp, 01Ch
pop edi
pop esi
test al, al
pop ebp
setne al
pop ebx
pop ecx
ret
loc_6e864d:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
and eax, 03FFFh
push ecx
lea edx, [eax*8 + _ZN11CWaterLevel12m_aTrianglesE]
push edx
call near ptr sub_6e5e90
add esp, 01Ch
pop edi
pop esi
test al, al
pop ebp
setne al
pop ebx
pop ecx
ret
loc_6e868b:
and eax, 03FFFh
jmp short loc_6e8696
loc_6e8692:
mov eax, dword ptr [esp + 01Ch]
loc_6e8696:
test byte ptr [eax*2 + unk_c215f9], 0C0h
lea eax, [eax*2 + unk_c215f8]
je near ptr loc_6e872b
mov esi, dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 020h]
mov dword ptr [esp + 010h], eax
nop
loc_6e86c0:
movzx eax, word ptr [eax]
mov ecx, eax
shr ecx, 0Eh
dec ecx
je short loc_6e86f0
dec ecx
jne short loc_6e871a
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push esi
push edi
push ebx
push ebp
push ecx
and eax, 03FFFh
push edx
lea eax, [eax*8 + _ZN11CWaterLevel12m_aTrianglesE]
push eax
call near ptr sub_6e5e90
jmp short loc_6e8713
loc_6e86f0:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push esi
push edi
push ebx
push ebp
push ecx
and eax, 03FFFh
lea eax, [eax + eax*4]
push edx
lea ecx, [eax*2 + _ZN11CWaterLevel8m_aQuadsE]
push ecx
call near ptr sub_6e5bb0
loc_6e8713:
add esp, 01Ch
test al, al
jne short loc_6e8759
loc_6e871a:
mov eax, dword ptr [esp + 010h]
add eax, 2
test byte ptr [eax + 1], 0C0h
mov dword ptr [esp + 010h], eax
jne short loc_6e86c0
loc_6e872b:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
pop ecx
ret
loc_6e8733:
mov eax, dword ptr [esp + 028h]
test eax, eax
mov edx, dword ptr [esp + 024h]
mov dword ptr [edx], 0
je short loc_6e874b
mov dword ptr [eax], 03F800000h
loc_6e874b:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_6e8759
mov dword ptr [eax], 0
loc_6e8759:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
pop ecx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6e8764:
dd offset loc_6e872b
dd offset loc_6e860c
dd offset loc_6e864d
dd offset loc_6e868b
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
