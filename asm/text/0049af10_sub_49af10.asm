.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _strtok:near
extern aSection:byte
extern strncmp:near
extern unk_85a510:byte
public sub_49af10
public loc_49af25
public loc_49af54
public loc_49af63
public loc_49af68
.text segment byte public use32 'CODE'
sub_49af10:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
test esi, esi
je short loc_49af63
loc_49af25:
mov al, byte ptr [esi]
cmp al, 023h
je short loc_49af54
test al, al
je short loc_49af54
push 7
push offset aSection
push esi
call near ptr strncmp
add esp, 0Ch
test eax, eax
je short loc_49af68
cmp byte ptr [esi], 065h
jne short loc_49af54
cmp byte ptr [esi + 1], 06Eh
jne short loc_49af54
cmp byte ptr [esi + 2], 064h
je short loc_49af63
loc_49af54:
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
test esi, esi
jne short loc_49af25
loc_49af63:
pop edi
xor eax, eax
pop esi
ret
loc_49af68:
shr ebp, 0
push offset unk_85a510
push esi
call near ptr _strtok
push offset unk_85a510
push 0
call near ptr _strtok
add esp, 010h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
