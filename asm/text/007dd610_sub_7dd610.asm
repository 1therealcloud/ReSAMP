.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
extern unk_88318c:byte
extern unk_8831a8:byte
extern unk_8831c4:byte
extern unk_8831e0:byte
public sub_7dd610
public loc_7dd66e
public loc_7dd6c5
public loc_7dd6e8
public loc_7dd70c
public loc_7dd75b
public loc_7dd76f
public loc_7dd781
public loc_7dd787
.text segment byte public use32 'CODE'
sub_7dd610:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
xor ebx, ebx
xor eax, eax
mov bl, byte ptr [esi + 012Bh]
mov al, byte ptr [esi + 0128h]
imul ebx, eax
imul ebx, dword ptr [esi + 0C8h]
add ebx, 7
shr ebx, 3
inc ebx
push ebx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0ECh], eax
mov byte ptr [eax], 0
mov al, byte ptr [esi + 0125h]
add esp, 8
test al, 010h
je short loc_7dd66e
mov ecx, dword ptr [esi + 0D8h]
inc ecx
push ecx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0F0h], eax
add esp, 8
mov byte ptr [eax], 1
loc_7dd66e:
test byte ptr [esi + 0125h], 0E0h
je near ptr loc_7dd70c
push edi
push ebx
push esi
call near ptr sub_7debd0
mov ecx, ebx
mov edi, eax
mov edx, ecx
xor eax, eax
shr ecx, 2
mov dword ptr [esi + 0E8h], edi
add esp, 8
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov al, byte ptr [esi + 0125h]
pop edi
test al, 020h
je short loc_7dd6c5
mov eax, dword ptr [esi + 0D8h]
inc eax
push eax
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0F4h], eax
add esp, 8
mov byte ptr [eax], 2
loc_7dd6c5:
test byte ptr [esi + 0125h], 040h
je short loc_7dd6e8
mov ecx, dword ptr [esi + 0D8h]
inc ecx
push ecx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0F8h], eax
add esp, 8
mov byte ptr [eax], 3
loc_7dd6e8:
mov al, byte ptr [esi + 0125h]
test al, al
jns short loc_7dd70c
mov edx, dword ptr [esi + 0D8h]
inc edx
push edx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0FCh], eax
add esp, 8
mov byte ptr [eax], 4
loc_7dd70c:
mov al, byte ptr [esi + 0123h]
test al, al
je short loc_7dd76f
test byte ptr [esi + 070h], 2
mov eax, dword ptr [esi + 0CCh]
jne short loc_7dd75b
mov ecx, dword ptr ds:[unk_8831c4]
xor edx, edx
sub eax, ecx
mov ecx, dword ptr ds:[unk_8831e0]
lea eax, [eax + ecx*1 - 1]
div ecx
mov edx, dword ptr [esi + 0C8h]
mov dword ptr [esi + 0D0h], eax
mov eax, dword ptr ds:[unk_88318c]
mov ecx, dword ptr ds:[unk_8831a8]
sub edx, eax
lea eax, [edx + ecx*1 - 1]
xor edx, edx
div ecx
jmp short loc_7dd781
loc_7dd75b:
mov ecx, dword ptr [esi + 0C8h]
mov dword ptr [esi + 0D0h], eax
mov dword ptr [esi + 0D4h], ecx
jmp short loc_7dd787
loc_7dd76f:
mov edx, dword ptr [esi + 0CCh]
mov eax, dword ptr [esi + 0C8h]
mov dword ptr [esi + 0D0h], edx
loc_7dd781:
mov dword ptr [esi + 0D4h], eax
loc_7dd787:
mov ecx, dword ptr [esi + 0B0h]
mov edx, dword ptr [esi + 0ACh]
mov dword ptr [esi + 084h], ecx
mov dword ptr [esi + 080h], edx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
