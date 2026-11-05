.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLocaleInfoA@16:byte
extern _atol:near
extern sub_82aad4:near
extern unk_8e31bc:byte
public sub_8344ca
public loc_8344fc
public loc_834506
.text segment byte public use32 'CODE'
sub_8344ca:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
and byte ptr [ebp - 6], 0
push 6
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 0Ch]
push eax
push 01004h
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetLocaleInfoA@16]
test eax, eax
jne short loc_8344fc
or eax, 0FFFFFFFFh
jmp short loc_834506
loc_8344fc:
lea eax, [ebp - 0Ch]
push eax
call near ptr _atol
pop ecx
loc_834506:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
leave
ret
.text ends
end
