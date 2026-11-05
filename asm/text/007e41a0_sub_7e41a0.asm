.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aInvalidSpltAft:byte
extern aMalformedSpltC:byte
extern aMissingIhdrB_6:byte
extern aSpltChunkHasBa:byte
extern sub_7d26e0:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e41a0
public loc_7e41c4
public loc_7e4207
public loc_7e421b
public loc_7e423b
public loc_7e425f
public loc_7e4288
public loc_7e42a5
public loc_7e42c5
public loc_7e42ca
public loc_7e42cc
public loc_7e431a
public loc_7e4326
public loc_7e433c
public loc_7e4352
public loc_7e4372
public loc_7e4380
public loc_7e4388
public loc_7e43aa
public loc_7e43e9
public loc_7e4414
public loc_7e4444
public loc_7e448f
public loc_7e44c0
public loc_7e44eb
.text segment byte public use32 'CODE'
sub_7e41a0:
sub esp, 010h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 068h]
test al, 1
jne near ptr loc_7e423b
push offset aMissingIhdrB_6
push edi
call near ptr sub_7d34f0
add esp, 8
loc_7e41c4:
mov ebp, dword ptr [esp + 02Ch]
lea edx, [ebp + 1]
push edx
push edi
call near ptr sub_7debd0
mov ebx, eax
push ebp
push ebx
push edi
call near ptr sub_7da850
push ebp
push ebx
push edi
call near ptr sub_7d2e30
push edi
call near ptr sub_7e1bf0
add esp, 024h
test eax, eax
je near ptr loc_7e4372
mov al, byte ptr [edi + 011Ch]
and al, 020h
je short loc_7e4207
mov ecx, dword ptr [edi + 06Ch]
test ch, 2
je short loc_7e421b
loc_7e4207:
test al, al
jne near ptr loc_7e4352
mov eax, dword ptr [edi + 06Ch]
test ah, 4
je near ptr loc_7e4352
loc_7e421b:
push offset aCrcError
push edi
call near ptr sub_7d3620
add esp, 8
push ebx
push edi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e423b:
test al, 4
je short loc_7e41c4
push offset aInvalidSpltAft
push edi
call near ptr sub_7d3510
mov eax, dword ptr [edi + 0B0h]
mov esi, dword ptr [esp + 034h]
add esp, 8
cmp esi, eax
mov dword ptr [esp + 024h], eax
jbe short loc_7e4288
loc_7e425f:
mov ebx, dword ptr [edi + 0B0h]
mov ebp, dword ptr [edi + 0ACh]
push ebx
push ebp
push edi
call near ptr sub_7da850
push ebx
push ebp
push edi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 03Ch]
add esp, 018h
sub esi, eax
cmp esi, eax
ja short loc_7e425f
loc_7e4288:
test esi, esi
je short loc_7e42a5
mov ebx, dword ptr [edi + 0ACh]
push esi
push ebx
push edi
call near ptr sub_7da850
push esi
push ebx
push edi
call near ptr sub_7d2e30
add esp, 018h
loc_7e42a5:
mov al, byte ptr [edi + 011Ch]
mov esi, 1
test al, 020h
mov eax, dword ptr [edi + 06Ch]
je short loc_7e42c5
and eax, 0300h
cmp eax, 0300h
jne short loc_7e42cc
jmp short loc_7e42ca
loc_7e42c5:
test ah, 8
je short loc_7e42cc
loc_7e42ca:
xor esi, esi
loc_7e42cc:
lea ecx, [esp + 02Ch]
push 4
push ecx
push edi
call near ptr sub_7da850
add esp, 0Ch
test esi, esi
je near ptr loc_7e44eb
lea edx, [esp + 02Ch]
push edx
call near ptr sub_7e19f0
mov edx, dword ptr [edi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je near ptr loc_7e44eb
mov al, byte ptr [edi + 011Ch]
and al, 020h
je short loc_7e431a
mov ecx, dword ptr [edi + 06Ch]
test ch, 2
je short loc_7e4326
loc_7e431a:
test al, al
jne short loc_7e433c
mov eax, dword ptr [edi + 06Ch]
test ah, 4
je short loc_7e433c
loc_7e4326:
push offset aCrcError
push edi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e433c:
push offset aCrcError
push edi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e4352:
push offset aCrcError
push edi
call near ptr sub_7d3550
add esp, 8
push ebx
push edi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e4372:
lea eax, [ebx + ebp*1]
mov esi, ebx
mov byte ptr [eax], 0
mov cl, byte ptr [ebx]
test cl, cl
je short loc_7e4388
loc_7e4380:
mov cl, byte ptr [esi + 1]
inc esi
test cl, cl
jne short loc_7e4380
loc_7e4388:
inc esi
cmp esi, eax
jbe short loc_7e43aa
push ebx
push edi
call near ptr sub_7dec70
push offset aMalformedSpltC
push edi
call near ptr sub_7d3510
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e43aa:
mov al, byte ptr [esi]
inc esi
xor ecx, ecx
mov byte ptr [esp + 014h], al
cmp al, 8
mov eax, ebx
setne cl
sub eax, esi
add eax, ebp
lea ecx, [ecx*4 + 6]
cdq
idiv ecx
test edx, edx
je short loc_7e43e9
push ebx
push edi
call near ptr sub_7dec70
push offset aSpltChunkHasBa
push edi
call near ptr sub_7d3510
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7e43e9:
mov dword ptr [esp + 01Ch], eax
lea eax, [eax + eax*4]
add eax, eax
push eax
push edi
call near ptr sub_7debd0
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 024h]
add esp, 8
xor ecx, ecx
test eax, eax
jle near ptr loc_7e44c0
xor eax, eax
mov dword ptr [esp + 02Ch], eax
loc_7e4414:
mov edx, dword ptr [esp + 018h]
add eax, edx
mov dl, byte ptr [esp + 014h]
cmp dl, 8
movzx dx, byte ptr [esi]
jne short loc_7e4444
inc esi
mov word ptr [eax], dx
movzx dx, byte ptr [esi]
inc esi
mov word ptr [eax + 2], dx
movzx dx, byte ptr [esi]
inc esi
mov word ptr [eax + 4], dx
movzx dx, byte ptr [esi]
inc esi
jmp short loc_7e448f
loc_7e4444:
movzx bp, byte ptr [esi + 1]
shl edx, 8
add edx, ebp
add esi, 2
mov word ptr [eax], dx
movzx dx, byte ptr [esi]
movzx bp, byte ptr [esi + 1]
shl edx, 8
add edx, ebp
add esi, 2
mov word ptr [eax + 2], dx
movzx dx, byte ptr [esi]
movzx bp, byte ptr [esi + 1]
shl edx, 8
add edx, ebp
add esi, 2
mov word ptr [eax + 4], dx
movzx dx, byte ptr [esi]
movzx bp, byte ptr [esi + 1]
shl edx, 8
add edx, ebp
add esi, 2
loc_7e448f:
mov word ptr [eax + 6], dx
movzx dx, byte ptr [esi]
movzx bp, byte ptr [esi + 1]
shl edx, 8
add edx, ebp
add esi, 2
mov word ptr [eax + 8], dx
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
inc ecx
add eax, 0Ah
cmp ecx, edx
mov dword ptr [esp + 02Ch], eax
jl near ptr loc_7e4414
loc_7e44c0:
mov ecx, dword ptr [esp + 028h]
lea eax, [esp + 010h]
push 1
push eax
push ecx
push edi
mov dword ptr [esp + 020h], ebx
call near ptr sub_7d26e0
push ebx
push edi
call near ptr sub_7dec70
mov edx, dword ptr [esp + 030h]
push edx
push edi
call near ptr sub_7dec70
add esp, 020h
loc_7e44eb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
