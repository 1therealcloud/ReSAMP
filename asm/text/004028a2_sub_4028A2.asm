.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e157:byte
extern unk_c9e15b:byte
extern unk_c9e193:byte
extern unk_c9e197:byte
extern unk_c9e19b:byte
extern unk_c9e1a8:byte
extern unk_c9e1b8:byte
extern unk_c9e1bc:byte
extern unk_c9e1fb:byte
extern unk_c9e28f:byte
extern unk_c9e532:byte
extern unk_c9e541:byte
extern unk_c9e61b:byte
extern unk_c9e83d:byte
extern unk_c9e84d:byte
extern unk_c9e862:byte
public _sub_4028A2
public loc_4028c3
public loc_4028ef
public loc_402926
public loc_40295f
public loc_402986
public loc_4029c0
public loc_4029c6
public loc_4029cd
public loc_4029d6
public loc_4029ea
public loc_4029f6
public loc_402a00
public loc_402a0c
public loc_402a21
public loc_402a2a
public loc_402a30
.text segment byte public use32 'CODE'
_sub_4028A2:
lea eax, ds:[unk_c9e1fb]
mov dword ptr [eax], 094h
push eax
call dword ptr ds:[unk_c9e61b]
lea eax, ds:[unk_c9e1fb]
cmp dword ptr [eax + 4], 5
jae short loc_4028c3
jmp short loc_4028ef
loc_4028c3:
lea eax, ds:[unk_c9e28f]
mov dword ptr [eax], 09Ch
push eax
call dword ptr ds:[unk_c9e61b]
lea eax, ds:[unk_c9e28f]
and word ptr [eax + 098h], 010h
jne near ptr loc_402a30
jmp near ptr loc_402a2a
loc_4028ef:
mov dword ptr ds:[unk_c9e157], 0
lea eax, ds:[unk_c9e157]
push eax
lea eax, ds:[unk_c9e15b]
push eax
push 080000002h
call dword ptr ds:[unk_c9e83d]
cmp eax, 0
je short loc_402926
mov dword ptr ds:[unk_c9e1bc], 0
jmp near ptr loc_402a21
loc_402926:
lea eax, ds:[unk_c9e193]
push eax
push 0
lea eax, ds:[unk_c9e197]
push eax
push 0
lea eax, ds:[unk_c9e19b]
push eax
push dword ptr ds:[unk_c9e157]
call dword ptr ds:[unk_c9e862]
cmp eax, 0
je short loc_40295f
mov dword ptr ds:[unk_c9e1bc], 0
jmp near ptr loc_402a0c
loc_40295f:
push dword ptr ds:[unk_c9e193]
push 040h
call dword ptr ds:[unk_c9e532]
mov dword ptr ds:[unk_c9e1b8], eax
cmp eax, 0
jne short loc_402986
mov dword ptr ds:[unk_c9e1bc], 0
jmp near ptr loc_402a0c
loc_402986:
lea eax, ds:[unk_c9e193]
push eax
push dword ptr ds:[unk_c9e1b8]
lea eax, ds:[unk_c9e197]
push eax
push 0
lea eax, ds:[unk_c9e19b]
push eax
push dword ptr ds:[unk_c9e157]
call dword ptr ds:[unk_c9e862]
cmp eax, 0
je short loc_4029c0
mov dword ptr ds:[unk_c9e1bc], 0
jmp short loc_402a00
loc_4029c0:
mov esi, dword ptr ds:[unk_c9e1b8]
loc_4029c6:
mov edi, esi
mov ecx, 0
loc_4029cd:
cmp byte ptr [edi], 0
je short loc_4029d6
inc ecx
inc edi
jmp short loc_4029cd
loc_4029d6:
lea edi, ds:[unk_c9e1a8]
repe cmpsb
je short loc_4029ea
add esi, ecx
inc esi
cmp byte ptr [esi], 0
je short loc_4029f6
jmp short loc_4029c6
loc_4029ea:
mov dword ptr ds:[unk_c9e1bc], 1
jmp short loc_402a00
loc_4029f6:
mov dword ptr ds:[unk_c9e1bc], 0
loc_402a00:
push dword ptr ds:[unk_c9e1b8]
call dword ptr ds:[unk_c9e541]
loc_402a0c:
cmp dword ptr ds:[unk_c9e157], 0
je short loc_402a21
mov eax, dword ptr ds:[unk_c9e157]
push eax
call dword ptr ds:[unk_c9e84d]
loc_402a21:
cmp dword ptr ds:[unk_c9e1bc], 0
jne short loc_402a30
loc_402a2a:
mov eax, 0
ret
loc_402a30:
mov eax, 1
ret
.text ends
end
