.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_6007a0:near
public sub_6040d0
public loc_6040e1
public loc_604129
public loc_604130
public loc_604169
public loc_6041a0
public loc_6041d0
public loc_6041e3
public loc_60420b
.text segment byte public use32 'CODE'
sub_6040d0:
sub esp, 060h
push ebx
push ebp
push esi
mov ebx, ecx
xor esi, esi
push edi
mov dword ptr [esp + 010h], ebx
xor ecx, ecx
loc_6040e1:
mov dword ptr [esp + ecx*4 + 03Ch], 0C8h
mov dword ptr [esp + ecx*4 + 054h], esi
inc ecx
cmp ecx, 6
jl short loc_6040e1
xor eax, eax
mov dword ptr [esp + 014h], eax
mov word ptr [esp + 018h], ax
mov eax, 0C8h
mov ecx, 6
lea edi, [esp + 024h]
rep stosd
mov al, byte ptr [esp + 078h]
xor edx, edx
test al, al
setne dl
xor ecx, ecx
lea ebp, [edx + ebx*1 + 030h]
mov edx, dword ptr [esp + 074h]
lea edi, [edx + ebx*1 + 018h]
jmp short loc_604130
loc_604129:
mov ebx, dword ptr [esp + 010h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_604130:
mov al, byte ptr [edi]
test al, al
jbe short loc_604169
mov edx, dword ptr [ebx + ecx*4]
cmp edx, -1
je short loc_604169
cmp edx, dword ptr [esp + 07Ch]
je short loc_604169
cmp edx, dword ptr [esp + 080h]
je short loc_604169
cmp edx, dword ptr [esp + 084h]
je short loc_604169
cmp byte ptr [ebp], 0
je short loc_604169
mov dword ptr [esp + esi*4 + 024h], edx
mov byte ptr [esp + esi*1 + 014h], al
mov byte ptr [esp + esi*1 + 01Ch], cl
inc esi
loc_604169:
inc ecx
add ebp, 2
add edi, 4
cmp ecx, 6
jl short loc_604129
mov edx, dword ptr [esp + 08Ch]
pop edi
test esi, esi
pop esi
pop ebp
mov word ptr [edx], 0C8h
pop ebx
jle near ptr loc_60420b
fld dword ptr ds:[fZero]
mov dword ptr [esp + 05Ch], 6
xor eax, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6041a0:
mov ecx, dword ptr [esp + eax*4 + 014h]
mov dword ptr [esp + eax*4 + 02Ch], ecx
movzx ecx, byte ptr [esp + eax*1 + 4]
mov dword ptr [esp + 068h], ecx
inc eax
fiadd dword ptr [esp + 068h]
fst dword ptr [esp + eax*4 + 040h]
mov ecx, dword ptr [esp + 05Ch]
cmp eax, ecx
jl short loc_6041a0
xor eax, eax
test ecx, ecx
jle short loc_6041e3
fdivr dword ptr ds:[fOne]
mov edi, edi
loc_6041d0:
fld st(0)
inc eax
fmul dword ptr [esp + eax*4 + 040h]
fstp dword ptr [esp + eax*4 + 040h]
mov ecx, dword ptr [esp + 05Ch]
cmp eax, ecx
jl short loc_6041d0
loc_6041e3:
mov ecx, dword ptr [esp + 078h]
fstp st(0)
lea eax, [esp + 068h]
push eax
push edx
push ecx
lea ecx, [esp + 038h]
call near ptr sub_6007a0
mov edx, dword ptr [esp + 080h]
mov word ptr [edx], 0FFFFh
add esp, 060h
ret 020h
loc_60420b:
mov eax, dword ptr [esp + 080h]
mov word ptr [eax], 0FFFFh
add esp, 060h
ret 020h
db 090h,090h,090h
.text ends
end
