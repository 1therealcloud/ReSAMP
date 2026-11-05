.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aMissingIhdr_15:byte
extern aUnknownCompr_3:byte
extern aZeroLengthZtxt:byte
extern sub_7d2410:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7e1c90:near
public sub_7e6370
public loc_7e638f
public loc_7e639b
public loc_7e63e0
public loc_7e63e8
public loc_7e63ea
public loc_7e645d
public loc_7e6469
public loc_7e6489
public loc_7e64a9
public loc_7e64b7
public loc_7e64bf
public loc_7e64d6
public loc_7e64ef
public loc_7e64f0
.text segment byte public use32 'CODE'
sub_7e6370:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
test byte ptr [esi + 068h], 1
jne short loc_7e638f
push offset aMissingIhdr_15
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e638f:
mov eax, dword ptr [esi + 068h]
test al, 4
je short loc_7e639b
or al, 8
mov dword ptr [esi + 068h], eax
loc_7e639b:
mov ebp, dword ptr [esp + 024h]
lea eax, [ebp + 1]
push eax
push esi
call near ptr sub_7debd0
mov ebx, eax
push ebp
push ebx
push esi
call near ptr sub_7da850
push ebp
push ebx
push esi
call near ptr sub_7d2e30
mov al, byte ptr [esi + 011Ch]
add esp, 020h
test al, 020h
mov edi, 1
je short loc_7e63e0
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e63ea
jmp short loc_7e63e8
loc_7e63e0:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e63ea
loc_7e63e8:
xor edi, edi
loc_7e63ea:
lea edx, [esp + 010h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e64a9
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 011h]
mov edx, dword ptr [esp + 012h]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
mov edi, dword ptr [esi + 0110h]
add eax, ecx
mov ecx, dword ptr [esp + 013h]
shl eax, 8
and edx, 0FFh
and ecx, 0FFh
add eax, edx
xor edx, edx
shl eax, 8
add eax, ecx
cmp eax, edi
setne dl
mov eax, edx
test eax, eax
je short loc_7e64a9
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e645d
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e6469
loc_7e645d:
test al, al
jne short loc_7e6489
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e6489
loc_7e6469:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
push ebx
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e6489:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
push ebx
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e64a9:
lea eax, [ebx + ebp*1]
mov edi, ebx
mov byte ptr [eax], 0
mov cl, byte ptr [ebx]
test cl, cl
je short loc_7e64bf
loc_7e64b7:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_7e64b7
loc_7e64bf:
cmp edi, eax
jne short loc_7e64d6
push offset aZeroLengthZtxt
push esi
or ebp, 0FFFFFFFFh
call near ptr sub_7d3510
add esp, 8
jmp short loc_7e64f0
loc_7e64d6:
movsx ebp, byte ptr [edi + 1]
inc edi
test ebp, ebp
je short loc_7e64ef
push offset aUnknownCompr_3
push esi
call near ptr sub_7d3510
add esp, 8
xor ebp, ebp
loc_7e64ef:
inc edi
loc_7e64f0:
mov ecx, dword ptr [esp + 024h]
lea eax, [esp + 024h]
sub edi, ebx
push eax
push edi
push ecx
push ebx
push ebp
push esi
mov dword ptr [esp + 034h], edi
call near ptr sub_7e1c90
push 010h
push esi
mov ebx, eax
call near ptr sub_7debd0
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
mov edi, eax
mov eax, dword ptr [esp + 044h]
push 1
push edi
add edx, ebx
push ecx
push esi
mov dword ptr [edi], ebp
mov dword ptr [edi + 4], ebx
mov dword ptr [edi + 8], edx
mov dword ptr [edi + 0Ch], eax
call near ptr sub_7d2410
push edi
push esi
call near ptr sub_7dec70
push ebx
push esi
call near ptr sub_7dec70
add esp, 040h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
