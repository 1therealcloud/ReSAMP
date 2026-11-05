.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnknownFilterH:byte
extern sub_7d3510:near
extern sub_7debd0:near
extern unk_859060:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_86b300:byte
extern unk_8830b0:byte
public sub_7d0df0
public loc_7d0e1c
public loc_7d0e25
public loc_7d0e38
public loc_7d0e3a
public loc_7d0e71
public loc_7d0e81
public loc_7d0eb1
public loc_7d0ed0
public loc_7d0ed3
public loc_7d0edd
public loc_7d0f0a
public loc_7d0f90
public loc_7d0f99
public loc_7d0fc4
public loc_7d0fe6
public loc_7d0fed
public loc_7d10a3
public loc_7d10bb
.text segment byte public use32 'CODE'
sub_7d0df0:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 014h
mov eax, dword ptr [ebp + 0Ch]
push ebx
push esi
cmp eax, 3
push edi
jl short loc_7d0e1c
mov eax, dword ptr [ebp + 8]
push offset aUnknownFilterH
push eax
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7d0e1c:
test eax, eax
jne short loc_7d0e25
mov eax, 1
loc_7d0e25:
mov ebx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
test ebx, ebx
jl short loc_7d0e38
test edi, edi
je short loc_7d0e38
cmp eax, 1
jne short loc_7d0e3a
loc_7d0e38:
xor ebx, ebx
loc_7d0e3a:
mov esi, dword ptr [ebp + 8]
test ebx, ebx
mov byte ptr [esi + 01ADh], bl
mov byte ptr [esi + 01ACh], al
jle near ptr loc_7d0f99
mov eax, dword ptr [esi + 01B0h]
test eax, eax
jne short loc_7d0e81
push ebx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 01B0h], eax
add esp, 8
xor eax, eax
test ebx, ebx
jle short loc_7d0e81
loc_7d0e71:
mov ecx, dword ptr [esi + 01B0h]
inc eax
cmp eax, ebx
mov byte ptr [eax + ecx*1 - 1], 0FFh
jl short loc_7d0e71
loc_7d0e81:
mov eax, dword ptr [esi + 01B4h]
test eax, eax
jne short loc_7d0ed3
lea edi, [ebx + ebx*1]
push edi
push esi
call near ptr sub_7debd0
push edi
push esi
mov dword ptr [esi + 01B4h], eax
call near ptr sub_7debd0
mov dword ptr [esi + 01B8h], eax
add esp, 010h
xor eax, eax
test ebx, ebx
jle short loc_7d0ed0
loc_7d0eb1:
mov edx, dword ptr [esi + 01B4h]
inc eax
cmp eax, ebx
mov word ptr [edx + eax*2 - 2], 0100h
mov ecx, dword ptr [esi + 01B8h]
mov word ptr [ecx + eax*2 - 2], 0100h
jl short loc_7d0eb1
loc_7d0ed0:
mov edi, dword ptr [ebp + 014h]
loc_7d0ed3:
xor ecx, ecx
test ebx, ebx
jle near ptr loc_7d0f99
loc_7d0edd:
fld qword ptr [edi + ecx*8]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_7d0f0a
mov edx, dword ptr [esi + 01B4h]
mov word ptr [edx + ecx*2], 0100h
mov eax, dword ptr [esi + 01B8h]
mov word ptr [eax + ecx*2], 0100h
jmp near ptr loc_7d0f90
loc_7d0f0a:
fld qword ptr [edi + ecx*8]
fmul qword ptr ds:[unk_8830b0]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 014h]
fnstcw word ptr [esp + 0Eh]
fld dword ptr [esp + 014h]
mov ax, word ptr [esp + 0Eh]
or ah, 0Ch
mov word ptr [esp + 0Ch], ax
fldcw word ptr [esp + 0Ch]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 0Eh]
mov edx, dword ptr [esi + 01B8h]
mov ax, word ptr [esp + 018h]
fld qword ptr ds:[unk_8830b0]
mov word ptr [edx + ecx*2], ax
fdiv qword ptr [edi + ecx*8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 014h]
fnstcw word ptr [esp + 012h]
fld dword ptr [esp + 014h]
mov ax, word ptr [esp + 012h]
or ah, 0Ch
mov word ptr [esp + 010h], ax
fldcw word ptr [esp + 010h]
fistp dword ptr [esp + 01Ch]
fldcw word ptr [esp + 012h]
mov edx, dword ptr [esi + 01B4h]
mov ax, word ptr [esp + 01Ch]
mov word ptr [edx + ecx*2], ax
loc_7d0f90:
inc ecx
cmp ecx, ebx
jl near ptr loc_7d0edd
loc_7d0f99:
mov eax, dword ptr [esi + 01BCh]
test eax, eax
jne short loc_7d0fe6
push 0Ah
push esi
call near ptr sub_7debd0
push 0Ah
push esi
mov dword ptr [esi + 01BCh], eax
call near ptr sub_7debd0
add esp, 010h
mov dword ptr [esi + 01C0h], eax
xor eax, eax
loc_7d0fc4:
mov ecx, dword ptr [esi + 01BCh]
add eax, 2
cmp eax, 0Ah
mov word ptr [eax + ecx*1 - 2], 8
mov edx, dword ptr [esi + 01C0h]
mov word ptr [eax + edx*1 - 2], 8
jl short loc_7d0fc4
loc_7d0fe6:
mov edi, dword ptr [ebp + 018h]
xor ecx, ecx
mov edx, edi
loc_7d0fed:
test edi, edi
je near ptr loc_7d10a3
fld qword ptr [edx]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jnp near ptr loc_7d10a3
fld qword ptr [edx]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
and eax, 0100h
jne near ptr loc_7d10bb
fld qword ptr ds:[unk_86b300]
fdiv qword ptr [edx]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 01Ch]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 010h]
mov eax, dword ptr [esi + 01C0h]
mov bx, word ptr [esp + 018h]
mov word ptr [ecx + eax*1], bx
fld qword ptr [edx]
fmul qword ptr ds:[unk_86b300]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 01Ch]
fnstcw word ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
mov ax, word ptr [esp + 0Ch]
or ah, 0Ch
mov word ptr [esp + 0Eh], ax
fldcw word ptr [esp + 0Eh]
fistp dword ptr [esp + 014h]
fldcw word ptr [esp + 0Ch]
mov eax, dword ptr [esi + 01BCh]
mov bx, word ptr [esp + 014h]
mov word ptr [ecx + eax*1], bx
jmp short loc_7d10bb
loc_7d10a3:
mov eax, dword ptr [esi + 01BCh]
mov word ptr [ecx + eax*1], 8
mov eax, dword ptr [esi + 01C0h]
mov word ptr [ecx + eax*1], 8
loc_7d10bb:
add ecx, 2
add edx, 8
cmp ecx, 0Ah
jl near ptr loc_7d0fed
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
