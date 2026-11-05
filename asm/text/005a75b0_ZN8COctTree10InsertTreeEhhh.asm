.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CPoolI8COctTreeS0_E3NewEv:near
extern _ZN8COctTree14RemoveChildrenEv:near
extern _ZN8COctTree8ms_levelE:byte
extern _ZN8COctTreeC2Ev:near
extern _ZN8COctTreeD2Ev:near
extern octTreePool:byte
extern unk_bc12dc:byte
extern unk_bc12e8:byte
public _ZN8COctTree10InsertTreeEhhh
public loc_5a764f
public loc_5a7651
public loc_5a7666
public loc_5a7686
public loc_5a7699
public loc_5a76a4
public loc_5a76e2
public loc_5a76fc
.text segment byte public use32 'CODE'
_ZN8COctTree10InsertTreeEhhh:
movzx edx, byte ptr [esp + 8]
movzx eax, byte ptr [esp + 4]
push ebx
push ebp
movzx ebp, byte ptr [esp + 014h]
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN8COctTree8ms_levelE]
push edi
mov ebx, edx
shl ebx, cl
mov edi, ebp
shl edi, cl
sar ebx, 6
and ebx, 2
sar edi, 7
and edi, 1
add edi, ebx
mov ebx, eax
shl ebx, cl
sar ebx, 5
and ebx, 4
add edi, ebx
inc ecx
mov dword ptr ds:[_ZN8COctTree8ms_levelE], ecx
mov ecx, dword ptr [esi + 01Ch]
mov ebx, dword ptr [esi + 020h]
add ecx, eax
add ebx, edx
mov edx, dword ptr [esi + 024h]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esi + 4]
add edx, ebp
inc ecx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 4], ecx
cmp dword ptr ds:[_ZN8COctTree8ms_levelE], 8
mov ebx, 1
je near ptr loc_5a76e2
cmp byte ptr [esi + 8], bl
je near ptr loc_5a76e2
mov ax, word ptr [esi + edi*2 + 0Ah]
test ax, ax
jge short loc_5a7686
mov ecx, offset octTreePool
call near ptr _ZN5CPoolI8COctTreeS0_E3NewEv
test eax, eax
je short loc_5a764f
mov ecx, eax
call near ptr _ZN8COctTreeC2Ev
jmp short loc_5a7651
loc_5a764f:
xor eax, eax
loc_5a7651:
test eax, eax
mov ebp, eax
jne short loc_5a7666
pop edi
pop esi
pop ebp
mov byte ptr ds:[unk_bc12dc], bl
xor al, al
pop ebx
ret 0Ch
loc_5a7666:
sub eax, dword ptr ds:[octTreePool]
mov ecx, eax
mov eax, 066666667h
imul ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov word ptr [esi + edi*2 + 0Ah], dx
jmp short loc_5a76a4
loc_5a7686:
mov ecx, dword ptr ds:[unk_bc12e8]
movsx eax, ax
cmp byte ptr [ecx + eax*1], 0
jns short loc_5a7699
xor ebp, ebp
jmp short loc_5a76a4
loc_5a7699:
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[octTreePool]
lea ebp, [eax + edx*8]
loc_5a76a4:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ebp]
push eax
mov eax, dword ptr [esp + 018h]
push ecx
push eax
mov ecx, ebp
call dword ptr [edx]
mov cl, byte ptr ds:[unk_bc12dc]
test cl, cl
je short loc_5a76fc
cmp dword ptr [ebp + 4], 2
jge short loc_5a76fc
push ebx
mov ecx, ebp
call near ptr _ZN8COctTreeD2Ev
mov word ptr [esi + edi*2 + 0Ah], 0FFFFh
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 0Ch
loc_5a76e2:
mov dword ptr ds:[_ZN8COctTree8ms_levelE], 0
mov ecx, esi
mov byte ptr [esi + 8], bl
call near ptr _ZN8COctTree14RemoveChildrenEv
cmp dword ptr [esi + 4], ebx
sete al
loc_5a76fc:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
