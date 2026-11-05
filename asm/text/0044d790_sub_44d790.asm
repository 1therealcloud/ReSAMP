.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_44d790
public loc_44d7dc
public loc_44d7f9
public loc_44d801
public loc_44d80a
.text segment byte public use32 'CODE'
sub_44d790:
push ebx
push ebp
push esi
movzx esi, word ptr [esp + 010h]
mov eax, dword ptr [ecx + esi*4 + 0804h]
test eax, eax
push edi
je short loc_44d801
movzx edx, word ptr [esp + 018h]
mov edi, dword ptr [ecx + edx*4 + 0804h]
test edi, edi
je short loc_44d801
mov edx, dword ptr [esp + 014h]
shr edx, 010h
imul edx, edx, 01Ch
add eax, edx
xor ebx, ebx
mov bl, byte ptr [eax + 018h]
xor edi, edi
and ebx, 0Fh
jle short loc_44d801
movsx edx, word ptr [eax + 010h]
mov esi, dword ptr [ecx + esi*4 + 0A44h]
xor eax, eax
lea esp, [esp]
loc_44d7dc:
mov bp, word ptr [esp + 018h]
add eax, edx
cmp word ptr [esi + eax*4], bp
lea eax, [esi + eax*4]
jne short loc_44d7f9
mov ebp, dword ptr [esp + 018h]
shr ebp, 010h
cmp word ptr [eax + 2], bp
je short loc_44d80a
loc_44d7f9:
inc edi
movsx eax, di
cmp eax, ebx
jl short loc_44d7dc
loc_44d801:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 8
loc_44d80a:
movzx eax, word ptr [esp + 014h]
movsx esi, di
add esi, dword ptr [ecx + eax*4 + 0C84h]
mov al, byte ptr [edx + esi*1]
pop edi
pop esi
pop ebp
and al, 1
pop ebx
ret 8
db 073h,030h ; jae 0x44d857
sti
call dword ptr [eax - 06F6F6F70h]
nop
nop
.text ends
end
