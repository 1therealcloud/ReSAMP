.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a8c:byte
extern unk_859a90:byte
public sub_44dd10
public loc_44dd41
public loc_44dd6c
public loc_44dd95
public loc_44ddbe
public loc_44ddc2
public loc_44ddd2
public loc_44dddf
public loc_44dde4
public loc_44dded
.text segment byte public use32 'CODE'
sub_44dd10:
fld dword ptr [esp + 4]
push ebx
fsub dword ptr ds:[unk_859a90]
push ebp
push esi
push edi
fmul dword ptr ds:[unk_859a8c]
mov ebp, ecx
call near ptr __ftol2
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov esi, ecx
cmp esi, 7
jl short loc_44dd41
mov esi, 7
loc_44dd41:
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov edi, edx
cmp edi, 7
jl short loc_44dd6c
mov edi, 7
loc_44dd6c:
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor ebx, ebx
test eax, eax
setle bl
dec ebx
and ebx, eax
cmp ebx, 7
jl short loc_44dd95
mov ebx, 7
loc_44dd95:
fld dword ptr [esp + 020h]
fsub dword ptr ds:[unk_859a90]
fmul dword ptr ds:[unk_859a8c]
call near ptr __ftol2
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
cmp edx, 7
jl short loc_44ddbe
mov edx, 7
loc_44ddbe:
cmp esi, ebx
jg short loc_44dde4
loc_44ddc2:
cmp edi, edx
mov ecx, edi
jg short loc_44dddf
lea eax, [esi + edi*8]
lea eax, [ebp + eax*4 + 0804h]
loc_44ddd2:
cmp dword ptr [eax], 0
je short loc_44dded
inc ecx
add eax, 020h
cmp ecx, edx
jle short loc_44ddd2
loc_44dddf:
inc esi
cmp esi, ebx
jle short loc_44ddc2
loc_44dde4:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 010h
loc_44dded:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
