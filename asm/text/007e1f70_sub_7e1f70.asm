.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aInvalidIhdrChu:byte
extern aOutOfPlaceIhdr:byte
extern sub_7d1d60:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
public sub_7e1f70
public loc_7e1f8f
public loc_7e1fa4
public loc_7e1feb
public loc_7e1ff3
public loc_7e1ff5
public loc_7e2066
public loc_7e2072
public loc_7e207f
public loc_7e208a
public loc_7e208d
public loc_7e2161
public loc_7e216a
public loc_7e2173
public loc_7e217c
public loc_7e2183
public loc_7e21cc
.text segment byte public use32 'CODE'
sub_7e1f70:
sub esp, 018h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
test byte ptr [esi + 068h], 1
je short loc_7e1f8f
push offset aOutOfPlaceIhdr
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e1f8f:
cmp dword ptr [esp + 034h], 0Dh
je short loc_7e1fa4
push offset aInvalidIhdrChu
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e1fa4:
mov ebp, dword ptr [esi + 068h]
mov edi, 1
lea eax, [esp + 018h]
push 0Dh
or ebp, edi
push eax
push esi
mov dword ptr [esi + 068h], ebp
call near ptr sub_7da850
lea ecx, [esp + 024h]
push 0Dh
push ecx
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 018h
test al, 020h
je short loc_7e1feb
mov edx, dword ptr [esi + 06Ch]
and edx, 0300h
cmp edx, 0300h
jne short loc_7e1ff5
jmp short loc_7e1ff3
loc_7e1feb:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e1ff5
loc_7e1ff3:
xor edi, edi
loc_7e1ff5:
lea eax, [esp + 010h]
push 4
push eax
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e208d
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 011h]
mov eax, dword ptr [esp + 012h]
and ecx, 0FFh
shl ecx, 8
and edx, 0FFh
and eax, 0FFh
add ecx, edx
mov edx, dword ptr [esp + 013h]
shl ecx, 8
add ecx, eax
and edx, 0FFh
shl ecx, 8
add ecx, edx
mov edx, dword ptr [esi + 0110h]
xor eax, eax
cmp ecx, edx
setne al
test eax, eax
je short loc_7e208d
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e2066
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e2072
loc_7e2066:
test al, al
jne short loc_7e207f
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e207f
loc_7e2072:
push offset aCrcError
push esi
call near ptr sub_7d3620
jmp short loc_7e208a
loc_7e207f:
push offset aCrcError
push esi
call near ptr sub_7d3550
loc_7e208a:
add esp, 8
loc_7e208d:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 019h]
mov edx, dword ptr [esp + 01Ah]
mov edi, dword ptr [esp + 01Ch]
and ecx, 0FFh
and eax, 0FFh
shl ecx, 8
add ecx, eax
mov eax, dword ptr [esp + 01Bh]
shl ecx, 8
and edx, 0FFh
and edi, 0FFh
add ecx, edx
mov edx, dword ptr [esp + 01Dh]
shl ecx, 8
and eax, 0FFh
and edx, 0FFh
shl edi, 8
add ecx, eax
mov eax, dword ptr [esp + 01Eh]
add edi, edx
and eax, 0FFh
shl edi, 8
mov edx, dword ptr [esp + 01Fh]
mov ebx, dword ptr [esp + 021h]
add edi, eax
mov eax, dword ptr [esp + 023h]
and eax, 0FFh
mov ebp, dword ptr [esp + 022h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 024h]
and eax, 0FFh
and edx, 0FFh
shl edi, 8
and ebx, 0FFh
mov dword ptr [esp + 034h], eax
mov byte ptr [esi + 0123h], al
add edi, edx
mov edx, dword ptr [esp + 020h]
mov eax, ebx
and eax, 0FFh
and edx, 0FFh
and ebp, 0FFh
cmp eax, 6
mov dword ptr [esi + 0C8h], ecx
mov dword ptr [esi + 0CCh], edi
mov byte ptr [esi + 0127h], dl
mov byte ptr [esi + 0126h], bl
db 077h,029h ; ja 0x7e2183
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7e21cc]
dd offset loc_7e21cc
loc_7e2161:
mov byte ptr [esi + 012Ah], 1
jmp short loc_7e2183
loc_7e216a:
mov byte ptr [esi + 012Ah], 3
jmp short loc_7e2183
loc_7e2173:
mov byte ptr [esi + 012Ah], 2
jmp short loc_7e2183
loc_7e217c:
mov byte ptr [esi + 012Ah], 4
loc_7e2183:
mov al, byte ptr [esi + 012Ah]
imul dl
mov byte ptr [esi + 0129h], al
and eax, 0FFh
imul eax, ecx
add eax, 7
shr eax, 3
mov dword ptr [esi + 0D8h], eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 038h]
push ebp
push eax
push ebx
push edx
push edi
push ecx
mov ecx, dword ptr [esp + 04Ch]
push ecx
push esi
call near ptr sub_7d1d60
add esp, 024h
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
mov edi, edi
loc_7e21cc:
dd offset loc_7e2161
dd offset loc_7e2183
dd offset loc_7e216a
dd offset loc_7e2161
dd offset loc_7e2173
dd offset loc_7e2183
dd offset loc_7e217c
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
