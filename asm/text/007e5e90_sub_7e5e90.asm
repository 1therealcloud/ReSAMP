.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateTimeC:byte
extern aIncorrectTimeC:byte
extern aOutOfPlaceTime:byte
extern sub_7d25f0:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
public sub_7e5e90
public loc_7e5eb7
public loc_7e5ec3
public loc_7e5eec
public loc_7e5f15
public loc_7e5f32
public loc_7e5f5f
public loc_7e5f93
public loc_7e5fbc
public loc_7e5fd9
public loc_7e5ff9
public loc_7e5ffe
public loc_7e6000
public loc_7e6067
public loc_7e606f
public loc_7e6071
public loc_7e60af
public loc_7e60ee
public loc_7e60f6
public loc_7e60f8
public loc_7e612c
public loc_7e613e
public loc_7e614a
public loc_7e6160
public loc_7e6176
public loc_7e61c3
.text segment byte public use32 'CODE'
sub_7e5e90:
sub esp, 018h
push ebx
push ebp
mov ebx, dword ptr [esp + 028h]
push esi
mov esi, dword ptr [esp + 028h]
push edi
test byte ptr [esi + 068h], 1
jne near ptr loc_7e5f5f
push offset aOutOfPlaceTime
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e5eb7:
mov eax, dword ptr [esi + 068h]
test al, 4
je short loc_7e5ec3
or al, 8
mov dword ptr [esi + 068h], eax
loc_7e5ec3:
mov edi, dword ptr [esp + 034h]
cmp edi, 7
je near ptr loc_7e60af
push offset aIncorrectTimeC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 034h], eax
jbe short loc_7e5f15
loc_7e5eec:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 04Ch]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e5eec
loc_7e5f15:
test edi, edi
je short loc_7e5f32
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e5f32:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je near ptr loc_7e6067
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne near ptr loc_7e6071
jmp near ptr loc_7e606f
loc_7e5f5f:
test ebx, ebx
je near ptr loc_7e5eb7
mov eax, dword ptr [ebx + 8]
test ah, 2
je near ptr loc_7e5eb7
push offset aDuplicateTimeC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 03Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 02Ch], eax
jbe short loc_7e5fbc
loc_7e5f93:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 044h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e5f93
loc_7e5fbc:
test edi, edi
je short loc_7e5fd9
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e5fd9:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e5ff9
and eax, 0300h
cmp eax, 0300h
jne short loc_7e6000
jmp short loc_7e5ffe
loc_7e5ff9:
test ah, 8
je short loc_7e6000
loc_7e5ffe:
xor edi, edi
loc_7e6000:
lea ecx, [esp + 018h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e61c3
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 019h]
mov ecx, dword ptr [esp + 01Ah]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 01Bh]
shl edx, 8
and ecx, 0FFh
and eax, 0FFh
add edx, ecx
shl edx, 8
add edx, eax
xor eax, eax
cmp edx, edi
setne al
test eax, eax
je near ptr loc_7e61c3
jmp near ptr loc_7e612c
loc_7e6067:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e6071
loc_7e606f:
xor edi, edi
loc_7e6071:
lea edx, [esp + 034h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e61c3
lea eax, [esp + 034h]
push eax
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je near ptr loc_7e61c3
jmp short loc_7e612c
loc_7e60af:
lea edx, [esp + 010h]
push 7
push edx
push esi
call near ptr sub_7da850
lea eax, [esp + 01Ch]
push 7
push eax
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 018h
test al, 020h
mov edi, 1
je short loc_7e60ee
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e60f8
jmp short loc_7e60f6
loc_7e60ee:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e60f8
loc_7e60f6:
xor edi, edi
loc_7e60f8:
lea edx, [esp + 034h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je short loc_7e6176
lea eax, [esp + 034h]
push eax
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je short loc_7e6176
loc_7e612c:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e613e
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e614a
loc_7e613e:
test al, al
jne short loc_7e6160
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e6160
loc_7e614a:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7e6160:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7e6176:
mov dl, byte ptr [esp + 016h]
mov al, byte ptr [esp + 015h]
mov cl, byte ptr [esp + 014h]
mov byte ptr [esp + 026h], dl
mov dl, byte ptr [esp + 013h]
mov byte ptr [esp + 025h], al
mov al, byte ptr [esp + 012h]
mov byte ptr [esp + 024h], cl
movzx cx, byte ptr [esp + 010h]
mov byte ptr [esp + 023h], dl
mov byte ptr [esp + 022h], al
movzx dx, byte ptr [esp + 011h]
lea eax, [esp + 020h]
shl ecx, 8
push eax
add ecx, edx
push ebx
push esi
mov word ptr [esp + 02Ch], cx
call near ptr sub_7d25f0
add esp, 0Ch
loc_7e61c3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
