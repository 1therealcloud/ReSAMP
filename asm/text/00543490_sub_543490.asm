.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_543490
public loc_5434d2
public loc_5434e2
public loc_543505
public loc_543518
public loc_54352a
public loc_54352d
.text segment byte public use32 'CODE'
sub_543490:
mov dl, byte ptr [ecx + 036h]
push edi
or dword ptr [ecx + 040h], 0200h
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esp + 8]
and dl, 7
cmp dl, 2
mov dword ptr [ecx + 03Ch], eax
jne short loc_5434e2
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_5434e2
mov eax, 0FFFFh
cmp word ptr [ecx + 045Ch], ax
mov edx, 03A98h
jne short loc_5434d2
mov word ptr [ecx + 045Ch], dx
loc_5434d2:
cmp word ptr [edi + 045Ch], ax
jne short loc_5434e2
mov word ptr [edi + 045Ch], dx
loc_5434e2:
mov edx, dword ptr [ecx + 040h]
shr edx, 01Ch
test dl, 1
je short loc_54352d
push ebx
mov bl, byte ptr [ecx + 0B9h]
push ebp
push esi
movzx esi, bl
xor eax, eax
test esi, esi
jle short loc_543518
lea edx, [ecx + 0BCh]
loc_543505:
cmp dword ptr [edx], edi
je short loc_54352a
movzx ebp, byte ptr [ecx + 0B9h]
inc eax
add edx, 4
cmp eax, ebp
jl short loc_543505
loc_543518:
cmp bl, 6
jae short loc_54352a
mov dword ptr [ecx + esi*4 + 0BCh], edi
inc byte ptr [ecx + 0B9h]
loc_54352a:
pop esi
pop ebp
pop ebx
loc_54352d:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
