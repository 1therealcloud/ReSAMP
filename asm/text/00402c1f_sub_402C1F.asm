.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e3bb:byte
extern unk_c9e86e:byte
extern unk_c9e87a:byte
extern unk_c9e8a2:byte
extern unk_c9e8e2:byte
extern unk_c9e926:byte
extern unk_c9e93e:byte
extern unk_c9e98e:byte
extern unk_c9e9aa:byte
extern unk_c9e9ae:byte
extern unk_c9e9b2:byte
extern unk_c9e9bf:byte
public _sub_402C1F
public loc_402c4c
public loc_402c83
public loc_402c95
public loc_402cc2
public loc_402cc8
public loc_402cde
public loc_402cf1
public loc_402d28
public loc_402d2c
public loc_402d2e
public loc_402d43
public loc_402d8a
public loc_402da6
public loc_402dac
public loc_402db2
.text segment byte public use32 'CODE'
_sub_402C1F:
cmp dword ptr ds:[unk_c9e9ae], 2
je near ptr loc_402d43
cmp dword ptr ds:[unk_c9e9ae], 1
je near ptr loc_402d43
push esi
lea esi, ds:[unk_c9e98e]
cmp dword ptr [esi], 028h
jb short loc_402c83
cmp dword ptr [esi], 031h
ja short loc_402c4c
jmp short loc_402c95
loc_402c4c:
cmp dword ptr [esi], 058h
je short loc_402c95
cmp dword ptr [esi], 059h
je short loc_402c95
cmp dword ptr [esi], 034h
je short loc_402c95
cmp dword ptr [esi], 035h
je short loc_402c95
cmp dword ptr [esi], 060h
je short loc_402c95
cmp dword ptr [esi], 055h
je short loc_402c95
cmp dword ptr [esi], 064h
je short loc_402c95
cmp dword ptr [esi], 065h
je short loc_402c95
cmp dword ptr [esi], 078h
je short loc_402c95
cmp dword ptr [esi], 079h
je short loc_402c95
cmp dword ptr [esi], 07Dh
je short loc_402c95
loc_402c83:
lea esi, ds:[unk_c9e8e2]
cmp dword ptr [esi], 0Ah
je short loc_402c95
mov eax, 0FFFFFF9Ch
pop esi
ret
loc_402c95:
pop esi
push 0
push 3
lea eax, ds:[unk_c9e926]
push eax
call dword ptr ds:[unk_c9e93e]
lea esi, ds:[unk_c9e9aa]
mov esi, dword ptr [esi]
mov eax, 0
cmp dword ptr ds:[unk_c9e926], 048h
jne short loc_402cc2
add esi, 040h
jmp short loc_402cc8
loc_402cc2:
add esi, dword ptr ds:[unk_c9e926]
loc_402cc8:
cmp dword ptr [esi], 0
je short loc_402cde
lea edi, ds:[unk_c9e3bb]
mov dword ptr [edi], esi
mov dword ptr [edi + 4], 0
mov eax, edi
loc_402cde:
push eax
lea esi, ds:[unk_c9e98e]
cmp dword ptr [esi], 028h
jb short loc_402d28
cmp dword ptr [esi], 031h
ja short loc_402cf1
jmp short loc_402d2c
loc_402cf1:
cmp dword ptr [esi], 058h
je short loc_402d2c
cmp dword ptr [esi], 059h
je short loc_402d2c
cmp dword ptr [esi], 034h
je short loc_402d2c
cmp dword ptr [esi], 035h
je short loc_402d2c
cmp dword ptr [esi], 060h
je short loc_402d2c
cmp dword ptr [esi], 055h
je short loc_402d2c
cmp dword ptr [esi], 064h
je short loc_402d2c
cmp dword ptr [esi], 065h
je short loc_402d2c
cmp dword ptr [esi], 078h
je short loc_402d2c
cmp dword ptr [esi], 079h
je short loc_402d2c
cmp dword ptr [esi], 07Dh
je short loc_402d2c
loc_402d28:
push 0
jmp short loc_402d2e
loc_402d2c:
push 1
loc_402d2e:
lea esi, ds:[unk_c9e9aa]
mov eax, dword ptr [esi]
push eax
call dword ptr ds:[unk_c9e93e]
mov eax, 0
ret
loc_402d43:
push 0
lea eax, ds:[unk_c9e9bf]
push eax
push dword ptr ds:[unk_c9e926]
lea esi, ds:[unk_c9e9aa]
mov eax, dword ptr [esi]
push eax
push dword ptr ds:[unk_c9e926]
lea esi, ds:[unk_c9e9aa]
mov eax, dword ptr [esi]
push eax
push dword ptr ds:[unk_c9e8a2]
lea esi, ds:[unk_c9e9b2]
push dword ptr [esi]
call dword ptr ds:[unk_c9e87a]
cmp eax, 0
je short loc_402dac
jmp short loc_402d8a
cmp eax, 0
je short loc_402dac
loc_402d8a:
cmp dword ptr ds:[unk_c9e926], 8
je short loc_402da6
lea esi, ds:[unk_c9e9b2]
push dword ptr [esi]
call dword ptr ds:[unk_c9e86e]
cmp eax, 0
je short loc_402db2
loc_402da6:
mov eax, 0
ret
loc_402dac:
mov eax, 0FFFFFF9Bh
ret
loc_402db2:
mov eax, 0FFFFFF9Ah
ret
.text ends
end
