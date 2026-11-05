.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtGetStringTypeA:near
extern ___crtLCMapStringA:near
extern __imp__GetCPInfo@8:byte
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9c080:byte
extern unk_c9c0a1:byte
extern unk_c9c1a4:byte
extern unk_c9c1c0:byte
public sub_832f9d
public loc_832fd2
public loc_832ff1
public loc_833018
public loc_833022
public loc_833097
public loc_8330b2
public loc_8330ba
public loc_8330cf
public loc_8330d6
public loc_8330dd
public loc_8330df
public loc_8330f5
public loc_8330fd
public loc_833115
public loc_83311c
public loc_833121
.text segment byte public use32 'CODE'
sub_832f9d:
push ebp
mov ebp, esp
sub esp, 0518h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push esi
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 018h]
push eax
push dword ptr ds:[unk_c9c1a4]
call dword ptr ds:[__imp__GetCPInfo@8]
cmp eax, 1
mov esi, 0100h
jne near ptr loc_8330dd
xor eax, eax
loc_832fd2:
mov byte ptr [ebp + eax*1 - 0118h], al
inc eax
cmp eax, esi
jb short loc_832fd2
mov al, byte ptr [ebp - 012h]
test al, al
mov byte ptr [ebp - 0118h], 020h
je short loc_833022
push ebx
lea edx, [ebp - 011h]
push edi
loc_832ff1:
movzx ecx, byte ptr [edx]
movzx eax, al
cmp eax, ecx
ja short loc_833018
sub ecx, eax
inc ecx
mov ebx, ecx
shr ecx, 2
lea edi, [ebp + eax*1 - 0118h]
mov eax, 020202020h
rep stosd
mov ecx, ebx
and ecx, 3
rep stosb
loc_833018:
inc edx
mov al, byte ptr [edx]
inc edx
test al, al
jne short loc_832ff1
pop edi
pop ebx
loc_833022:
push 0
push dword ptr ds:[unk_c9c080]
lea eax, [ebp - 0518h]
push dword ptr ds:[unk_c9c1a4]
push eax
push esi
lea eax, [ebp - 0118h]
push eax
push 1
call near ptr ___crtGetStringTypeA
push 0
push dword ptr ds:[unk_c9c1a4]
lea eax, [ebp - 0218h]
push esi
push eax
push esi
lea eax, [ebp - 0118h]
push eax
push esi
push dword ptr ds:[unk_c9c080]
call near ptr ___crtLCMapStringA
push 0
push dword ptr ds:[unk_c9c1a4]
lea eax, [ebp - 0318h]
push esi
push eax
push esi
lea eax, [ebp - 0118h]
push eax
push 0200h
push dword ptr ds:[unk_c9c080]
call near ptr ___crtLCMapStringA
add esp, 05Ch
xor eax, eax
loc_833097:
mov cx, word ptr [ebp + eax*2 - 0518h]
test cl, 1
je short loc_8330ba
or byte ptr [eax + unk_c9c0a1], 010h
mov cl, byte ptr [ebp + eax*1 - 0218h]
loc_8330b2:
mov byte ptr [eax + unk_c9c1c0], cl
jmp short loc_8330d6
loc_8330ba:
test cl, 2
je short loc_8330cf
or byte ptr [eax + unk_c9c0a1], 020h
mov cl, byte ptr [ebp + eax*1 - 0318h]
jmp short loc_8330b2
loc_8330cf:
and byte ptr [eax + unk_c9c1c0], 0
loc_8330d6:
inc eax
cmp eax, esi
jb short loc_833097
jmp short loc_833121
loc_8330dd:
xor eax, eax
loc_8330df:
cmp eax, 041h
jb short loc_8330fd
cmp eax, 05Ah
ja short loc_8330fd
or byte ptr [eax + unk_c9c0a1], 010h
mov cl, al
add cl, 020h
loc_8330f5:
mov byte ptr [eax + unk_c9c1c0], cl
jmp short loc_83311c
loc_8330fd:
cmp eax, 061h
jb short loc_833115
cmp eax, 07Ah
ja short loc_833115
or byte ptr [eax + unk_c9c0a1], 020h
mov cl, al
sub cl, 020h
jmp short loc_8330f5
loc_833115:
and byte ptr [eax + unk_c9c1c0], 0
loc_83311c:
inc eax
cmp eax, esi
jb short loc_8330df
loc_833121:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
call near ptr sub_82aad4
leave
ret
.text ends
end
