.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree10ReduceTreeEv:near
extern _ZN8COctTree14RemoveChildrenEv:near
extern _sub_5A6DE0:near
extern unk_bc12d8:byte
extern unk_bc12dc:byte
public _ZN12COctTreeBase6InsertEhhh
public loc_5a7760
public loc_5a77a3
public loc_5a77aa
public loc_5a77b1
public loc_5a77b8
public loc_5a77bf
public loc_5a77c6
public loc_5a77cd
public loc_5a77d4
public loc_5a77f2
public loc_5a77fb
public loc_5a782a
.text segment byte public use32 'CODE'
_ZN12COctTreeBase6InsertEhhh:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
xor ebx, ebx
loc_5a7760:
mov ecx, dword ptr [esp + 01Ch]
push ecx
push ebp
mov byte ptr ds:[unk_bc12dc], bl
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax]
test al, al
jne near ptr loc_5a77fb
cmp byte ptr ds:[unk_bc12dc], bl
je short loc_5a77f2
mov ecx, esi
mov dword ptr ds:[unk_bc12d8], ebx
call near ptr _ZN8COctTree10ReduceTreeEv
mov ecx, dword ptr ds:[unk_bc12d8]
xor eax, eax
cmp word ptr [ecx + 0Ah], bx
jl short loc_5a77a3
mov eax, 1
loc_5a77a3:
cmp word ptr [ecx + 0Ch], bx
jl short loc_5a77aa
inc eax
loc_5a77aa:
cmp word ptr [ecx + 0Eh], bx
jl short loc_5a77b1
inc eax
loc_5a77b1:
cmp word ptr [ecx + 010h], bx
jl short loc_5a77b8
inc eax
loc_5a77b8:
cmp word ptr [ecx + 012h], bx
jl short loc_5a77bf
inc eax
loc_5a77bf:
cmp word ptr [ecx + 014h], bx
jl short loc_5a77c6
inc eax
loc_5a77c6:
cmp word ptr [ecx + 016h], bx
jl short loc_5a77cd
inc eax
loc_5a77cd:
cmp word ptr [ecx + 018h], bx
jl short loc_5a77d4
inc eax
loc_5a77d4:
mov edx, dword ptr [esi + 028h]
dec eax
add edx, eax
mov dword ptr [esi + 028h], edx
mov byte ptr [ecx + 8], 1
call near ptr _ZN8COctTree14RemoveChildrenEv
cmp byte ptr ds:[unk_bc12dc], bl
jne near ptr loc_5a7760
loc_5a77f2:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 0Ch
loc_5a77fb:
cmp dword ptr [esi + 028h], ebx
jg short loc_5a782a
mov ecx, esi
mov dword ptr ds:[unk_bc12d8], ebx
call near ptr _ZN8COctTree10ReduceTreeEv
mov ecx, dword ptr ds:[unk_bc12d8]
call near ptr _sub_5A6DE0
mov edx, dword ptr [esi + 028h]
dec eax
add edx, eax
mov dword ptr [esi + 028h], edx
mov byte ptr [ecx + 8], 1
call near ptr _ZN8COctTree14RemoveChildrenEv
loc_5a782a:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
