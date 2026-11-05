.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d3940:byte
extern unk_8d3944:byte
extern unk_8d3948:byte
extern unk_c27994:byte
public _sub_6F0E80
public loc_6f0e92
public loc_6f0ea0
public loc_6f0ec1
public loc_6f0f1e
public loc_6f0f29
public loc_6f0f34
public loc_6f0f36
.text segment byte public use32 'CODE'
_sub_6F0E80:
push ecx
mov eax, dword ptr ds:[unk_c27994]
push ebx
xor bl, bl
test eax, eax
jne short loc_6f0e92
xor al, al
pop ebx
pop ecx
ret
loc_6f0e92:
push ebp
push esi
push edi
xor ebp, ebp
jmp short loc_6f0ea0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6f0ea0:
movsx eax, bp
mov edx, dword ptr [eax*4 + unk_c27994]
test edx, edx
je short loc_6f0f29
movzx edi, word ptr [edx + 0644h]
xor esi, esi
test edi, edi
jle short loc_6f0f1e
xor ecx, ecx
mov dword ptr [esp + 010h], ecx
loc_6f0ec1:
fld dword ptr ds:[unk_8d3940]
fsub dword ptr [edx + ecx*4 + 0748h]
fmul dword ptr ds:[unk_8d3948]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_8d3944]
faddp st(1), st(0)
fadd dword ptr [esp + 020h]
fld dword ptr [edx + ecx*8 + 0648h]
fsub dword ptr [esp + 018h]
fabs
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6f0f34
fld dword ptr [edx + ecx*8 + 064Ch]
fsub dword ptr [esp + 01Ch]
fabs
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6f0f36
mov eax, dword ptr [esp + 024h]
movzx ecx, bl
mov dword ptr [eax + ecx*4], edx
mov bl, 1
loc_6f0f1e:
inc ebp
cmp bp, 4
jl near ptr loc_6f0ea0
loc_6f0f29:
pop edi
pop esi
test bl, bl
pop ebp
setne al
pop ebx
pop ecx
ret
loc_6f0f34:
fstp st(0)
loc_6f0f36:
inc esi
movsx ecx, si
cmp ecx, edi
mov dword ptr [esp + 010h], ecx
jl near ptr loc_6f0ec1
jmp short loc_6f0f1e
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
