.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _strtok:near
extern aSection:byte
extern strcasecmp:near
extern strncmp:near
extern unk_85a510:byte
public _ZN9CShopping11FindSectionEiPKc
public loc_49ae8f
public loc_49aee2
public loc_49aef6
public loc_49af05
.text segment byte public use32 'CODE'
_ZN9CShopping11FindSectionEiPKc:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
push ebp
xor edi, edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
test esi, esi
je short loc_49af05
mov ebx, dword ptr [esp + 018h]
lea ecx, [ecx]
loc_49ae8f:
mov al, byte ptr [esi]
cmp al, 023h
je short loc_49aef6
test al, al
je short loc_49aef6
push 7
push offset aSection
push esi
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_49aee2
push offset unk_85a510
push esi
inc edi
call near ptr _strtok
push offset unk_85a510
push 0
call near ptr _strtok
add esp, 010h
cmp edi, 1
jne short loc_49aef6
push eax
push ebx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_49aef6
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_49aee2:
cmp byte ptr [esi], 065h
jne short loc_49aef6
cmp byte ptr [esi + 1], 06Eh
jne short loc_49aef6
cmp byte ptr [esi + 2], 064h
jne short loc_49aef6
dec edi
js short loc_49af05
loc_49aef6:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
test esi, esi
jne short loc_49ae8f
loc_49af05:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 0AFh,090h,090h,090h
.text ends
end
