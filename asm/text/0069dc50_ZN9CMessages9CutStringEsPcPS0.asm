.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CMessages9CutStringEsPcPS0_
public loc_69dc62
public loc_69dc74
public loc_69dcb0
public loc_69dcba
public loc_69dcc7
.text segment byte public use32 'CODE'
_ZN9CMessages9CutStringEsPcPS0_:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edx, esi
xor edi, edi
xor ecx, ecx
lea ebx, [edx + 1]
loc_69dc62:
mov al, byte ptr [edx]
inc edx
test al, al
jne short loc_69dc62
sub edx, ebx
test dx, dx
mov dword ptr [esp + 010h], edx
jle short loc_69dcc7
loc_69dc74:
cmp di, 8
jge short loc_69dcc7
mov ebp, dword ptr [esp + 020h]
movsx edx, cx
movsx ebx, di
lea eax, [edx + esi*1]
mov dword ptr [ebp + ebx*4], eax
mov eax, dword ptr [esp + 018h]
movsx ebx, ax
add ebx, edx
mov edx, dword ptr [esp + 010h]
movsx ebp, dx
inc edi
cmp ebx, ebp
jge short loc_69dcc7
add ecx, eax
movsx eax, cx
cmp byte ptr [eax + esi*1], 020h
je short loc_69dcba
jmp short loc_69dcb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69dcb0:
dec ecx
movsx eax, cx
cmp byte ptr [eax + esi*1], 020h
jne short loc_69dcb0
loc_69dcba:
movsx eax, cx
inc ecx
cmp cx, dx
mov byte ptr [eax + esi*1], 0
jl short loc_69dc74
loc_69dcc7:
mov ax, di
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end
