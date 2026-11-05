.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e1c0:byte
extern unk_c9e86e:byte
extern unk_c9e872:byte
extern unk_c9e87a:byte
extern unk_c9e8ae:byte
extern unk_c9e8b4:byte
extern unk_c9e9b2:byte
extern unk_c9e9bf:byte
public _sub_402A36
public loc_402add
public loc_402aed
public loc_402af4
public loc_402b02
.text segment byte public use32 'CODE'
_sub_402A36:
push ebx
push ecx
push edx
push esi
push edi
push ebp
test byte ptr ds:[unk_c9e1c0], 2
jne near ptr loc_402aed
push 0
push 0
push 3
push 0
push 3
push 0C0000000h
lea eax, ds:[unk_c9e8b4]
push eax
call dword ptr ds:[unk_c9e872]
cmp eax, -1
je near ptr loc_402af4
mov esi, offset unk_c9e9b2
mov dword ptr [esi], eax
lea eax, ds:[unk_c9e8ae]
mov word ptr [eax], 0
mov dword ptr [eax + 2], 0
push 0
lea eax, ds:[unk_c9e9bf]
push eax
push 6
lea eax, ds:[unk_c9e8ae]
push eax
push 6
lea eax, ds:[unk_c9e8ae]
push eax
push 09C402450h
lea esi, ds:[unk_c9e9b2]
push dword ptr [esi]
call dword ptr ds:[unk_c9e87a]
cmp eax, 0
je short loc_402add
lea eax, ds:[unk_c9e8ae]
cmp word ptr [eax + 2], 0FAFAh
jne short loc_402add
lea eax, ds:[unk_c9e8ae]
cmp word ptr [eax + 4], 0400h
jb short loc_402add
mov eax, 0
jmp short loc_402b02
loc_402add:
lea esi, ds:[unk_c9e9b2]
push dword ptr [esi]
call dword ptr ds:[unk_c9e86e]
jmp short loc_402af4
loc_402aed:
mov eax, 0FFFFFFFFh
jmp short loc_402b02
loc_402af4:
or byte ptr ds:[unk_c9e1c0], 2
mov eax, 0FFFFFFFFh
jmp short loc_402b02
loc_402b02:
pop ebp
pop edi
pop esi
pop edx
pop ecx
pop ebx
ret
.text ends
end
