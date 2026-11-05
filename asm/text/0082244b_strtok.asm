.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern sub_82aad4:near
extern unk_8e31bc:byte
public _strtok
public loc_822477
public loc_8224a1
public loc_8224a6
public loc_8224bf
public loc_8224c3
public loc_8224db
public loc_8224e2
public loc_8224e6
.text segment byte public use32 'CODE'
_strtok:
push ebp
mov ebp, esp
sub esp, 024h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
mov dword ptr [ebp - 4], eax
call near ptr __getptd
push 8
pop ecx
mov dword ptr [ebp + 0Ch], eax
xor eax, eax
lea edi, [ebp - 024h]
push 7
rep stosd
pop edi
loc_822477:
mov dl, byte ptr [esi]
movzx ecx, dl
mov eax, ecx
and ecx, edi
mov bl, 1
shl bl, cl
shr eax, 3
lea eax, [ebp + eax*1 - 024h]
or byte ptr [eax], bl
inc esi
test dl, dl
jne short loc_822477
mov edx, dword ptr [ebp + 8]
test edx, edx
jne short loc_8224a6
mov eax, dword ptr [ebp + 0Ch]
mov edx, dword ptr [eax + 018h]
jmp short loc_8224a6
loc_8224a1:
test al, al
je short loc_8224bf
inc edx
loc_8224a6:
mov al, byte ptr [edx]
movzx esi, al
xor ebx, ebx
mov ecx, esi
and ecx, edi
inc ebx
shl ebx, cl
shr esi, 3
mov cl, byte ptr [ebp + esi*1 - 024h]
db 084h,0D9h ; test cl, bl
jne short loc_8224a1
loc_8224bf:
mov ebx, edx
jmp short loc_8224db
loc_8224c3:
movzx esi, byte ptr [edx]
xor eax, eax
mov ecx, esi
and ecx, edi
inc eax
shl eax, cl
shr esi, 3
mov cl, byte ptr [ebp + esi*1 - 024h]
db 084h,0C1h ; test cl, al
jne short loc_8224e2
inc edx
loc_8224db:
cmp byte ptr [edx], 0
jne short loc_8224c3
jmp short loc_8224e6
loc_8224e2:
and byte ptr [edx], 0
inc edx
loc_8224e6:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax + 018h], edx
mov eax, ebx
sub eax, edx
neg eax
sbb eax, eax
xor ecx, dword ptr [ebp + 4]
pop edi
and eax, ebx
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
