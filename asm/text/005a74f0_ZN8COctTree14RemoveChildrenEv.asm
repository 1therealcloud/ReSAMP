.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree5emptyEv:near
extern _ZTV8COctTree:byte
extern octTreePool:byte
extern unk_bc12e8:byte
extern unk_bc12f0:byte
public _ZN8COctTree14RemoveChildrenEv
public loc_5a7500
public loc_5a7561
public loc_5a7566
.text segment byte public use32 'CODE'
_ZN8COctTree14RemoveChildrenEv:
push ebx
push esi
push edi
lea edi, [ecx + 0Ah]
mov ebx, 8
jmp short loc_5a7500
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a7500:
mov ax, word ptr [edi]
test ax, ax
jl short loc_5a7566
mov ecx, dword ptr ds:[unk_bc12e8]
movsx eax, ax
cmp byte ptr [ecx + eax*1], 0
js short loc_5a7561
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[octTreePool]
lea esi, [eax + edx*8]
test esi, esi
je short loc_5a7561
mov ecx, esi
mov dword ptr [esi], offset _ZTV8COctTree
call near ptr _ZN8COctTree5emptyEv
sub esi, dword ptr ds:[octTreePool]
mov eax, 066666667h
imul esi
mov eax, dword ptr ds:[unk_bc12e8]
sar edx, 4
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
or byte ptr [eax + edx*1], 080h
cmp edx, dword ptr ds:[unk_bc12f0]
jge short loc_5a7561
mov dword ptr ds:[unk_bc12f0], edx
loc_5a7561:
mov word ptr [edi], 0FFFFh
loc_5a7566:
add edi, 2
dec ebx
jne short loc_5a7500
pop edi
pop esi
pop ebx
ret
.text ends
end
