.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4028A2:near
extern unk_c9e0c6:byte
extern unk_c9e14b:byte
extern unk_c9e14f:byte
extern unk_c9e153:byte
extern unk_c9e18b:byte
extern unk_c9e18f:byte
extern unk_c9e82d:byte
extern unk_c9e896:byte
public _sub_402807
public loc_402813
public loc_402824
public loc_402844
public loc_402851
public loc_40285e
public loc_40289f
.text segment byte public use32 'CODE'
_sub_402807:
call near ptr _sub_4028A2
cmp eax, 1
je short loc_402813
jmp short loc_402844
loc_402813:
cmp dword ptr ds:[unk_c9e82d], 0
jne short loc_402824
xor eax, eax
mov ebx, 1
ret
loc_402824:
call dword ptr ds:[unk_c9e896]
lea ebx, ds:[unk_c9e0c6]
push ebx
push eax
call dword ptr ds:[unk_c9e82d]
cmp eax, 0
je short loc_40289f
mov eax, dword ptr ds:[unk_c9e0c6]
jmp short loc_40289f
loc_402844:
cmp dword ptr ds:[unk_c9e153], 2
je short loc_402851
xor eax, eax
jmp short loc_40289f
loc_402851:
cmp dword ptr ds:[unk_c9e14b], 0
jne short loc_40285e
xor eax, eax
jmp short loc_40289f
loc_40285e:
lea eax, ds:[unk_c9e18b]
push eax
lea eax, ds:[unk_c9e18f]
push eax
mov eax, 4
push eax
mov eax, 0FFFFFFFFh
push eax
push 0
call dword ptr ds:[unk_c9e14b]
mov eax, dword ptr ds:[unk_c9e18f]
mov eax, dword ptr [eax]
mov dword ptr ds:[unk_c9e0c6], eax
mov eax, dword ptr ds:[unk_c9e18f]
push eax
call dword ptr ds:[unk_c9e14f]
mov eax, dword ptr ds:[unk_c9e0c6]
jmp short loc_40289f
loc_40289f:
xor ebx, ebx
ret
.text ends
end
