.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aMissingIhdr_14:byte
extern sub_7d2410:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7e61d0
public loc_7e61ef
public loc_7e61fb
public loc_7e6240
public loc_7e6248
public loc_7e624a
public loc_7e62bd
public loc_7e62c9
public loc_7e62e9
public loc_7e6309
public loc_7e6318
public loc_7e6320
public loc_7e6325
.text segment byte public use32 'CODE'
sub_7e61d0:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
test byte ptr [esi + 068h], 1
jne short loc_7e61ef
push offset aMissingIhdr_14
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e61ef:
mov eax, dword ptr [esi + 068h]
test al, 4
je short loc_7e61fb
or al, 8
mov dword ptr [esi + 068h], eax
loc_7e61fb:
mov edi, dword ptr [esp + 024h]
lea eax, [edi + 1]
push eax
push esi
call near ptr sub_7debd0
mov ebp, eax
push edi
push ebp
push esi
call near ptr sub_7da850
push edi
push ebp
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 020h
test al, 020h
mov ebx, 1
je short loc_7e6240
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e624a
jmp short loc_7e6248
loc_7e6240:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e624a
loc_7e6248:
xor ebx, ebx
loc_7e624a:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test ebx, ebx
je near ptr loc_7e6309
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 011h]
mov edx, dword ptr [esp + 012h]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
mov ebx, dword ptr [esi + 0110h]
add eax, ecx
mov ecx, dword ptr [esp + 013h]
shl eax, 8
and edx, 0FFh
and ecx, 0FFh
add eax, edx
xor edx, edx
shl eax, 8
add eax, ecx
cmp eax, ebx
setne dl
mov eax, edx
test eax, eax
je short loc_7e6309
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e62bd
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e62c9
loc_7e62bd:
test al, al
jne short loc_7e62e9
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e62e9
loc_7e62c9:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
push ebp
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e62e9:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
push ebp
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e6309:
lea eax, [edi + ebp*1]
mov edi, ebp
mov byte ptr [eax], 0
mov cl, byte ptr [ebp]
test cl, cl
je short loc_7e6320
loc_7e6318:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_7e6318
loc_7e6320:
cmp edi, eax
je short loc_7e6325
inc edi
loc_7e6325:
push 010h
push esi
call near ptr sub_7debd0
mov ebx, eax
or ecx, 0FFFFFFFFh
xor eax, eax
push 1
mov dword ptr [ebx], 0FFFFFFFFh
mov dword ptr [ebx + 4], ebp
mov dword ptr [ebx + 8], edi
push ebx
repne scasb
mov eax, dword ptr [esp + 030h]
not ecx
dec ecx
push eax
push esi
mov dword ptr [ebx + 0Ch], ecx
call near ptr sub_7d2410
push ebp
push esi
call near ptr sub_7dec70
push ebx
push esi
call near ptr sub_7dec70
add esp, 028h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h
.text ends
end
