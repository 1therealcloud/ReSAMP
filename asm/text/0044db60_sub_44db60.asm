.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a8c:byte
extern unk_859a90:byte
extern unk_96efd0:byte
public sub_44db60
public loc_44db94
public loc_44dba8
public loc_44dbaa
public loc_44dbdb
public loc_44dbef
public loc_44dbf1
public loc_44dc21
public loc_44dc35
public loc_44dc37
public loc_44dc68
public loc_44dc7c
public loc_44dc7e
public loc_44dc90
public loc_44dcae
public loc_44dcbc
.text segment byte public use32 'CODE'
sub_44db60:
fld dword ptr [esp + 4]
push ebx
fsub dword ptr [esp + 014h]
push ebp
push esi
push edi
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 7
jge short loc_44db94
test ecx, ecx
jge short loc_44db94
xor ebp, ebp
jmp short loc_44dbaa
loc_44db94:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, 7
jl short loc_44dba8
mov eax, 7
loc_44dba8:
mov ebp, eax
loc_44dbaa:
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 020h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 7
jge short loc_44dbdb
jle short loc_44dbdb
mov edi, 7
jmp short loc_44dbf1
loc_44dbdb:
xor edx, edx
test eax, eax
setle dl
dec edx
and eax, edx
cmp eax, 7
jl short loc_44dbef
mov eax, 7
loc_44dbef:
mov edi, eax
loc_44dbf1:
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 020h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 7
jge short loc_44dc21
test ecx, ecx
jge short loc_44dc21
xor ebx, ebx
jmp short loc_44dc37
loc_44dc21:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, 7
jl short loc_44dc35
mov eax, 7
loc_44dc35:
mov ebx, eax
loc_44dc37:
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 020h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 7
jge short loc_44dc68
jle short loc_44dc68
mov esi, 7
jmp short loc_44dc7e
loc_44dc68:
xor edx, edx
test eax, eax
setle dl
dec edx
and eax, edx
cmp eax, 7
jl short loc_44dc7c
mov eax, 7
loc_44dc7c:
mov esi, eax
loc_44dc7e:
cmp ebp, edi
jg short loc_44dcbc
sub edi, ebp
inc edi
lea edx, [ebx + ebp*8 + unk_96efd0]
mov dword ptr [esp + 020h], edi
loc_44dc90:
cmp ebx, esi
jg short loc_44dcae
mov ecx, esi
sub ecx, ebx
inc ecx
mov ebp, ecx
shr ecx, 2
mov eax, 01010101h
mov edi, edx
rep stosd
mov ecx, ebp
and ecx, 3
rep stosb
loc_44dcae:
mov eax, dword ptr [esp + 020h]
add edx, 8
dec eax
mov dword ptr [esp + 020h], eax
jne short loc_44dc90
loc_44dcbc:
pop edi
pop esi
pop ebp
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
