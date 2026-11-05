.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree10ReduceTreeEv:near
extern _ZN8COctTree14RemoveChildrenEv:near
extern unk_bc12d8:byte
public _ZN12COctTreeBase14ReduceBranchesEi
public loc_5a7850
public loc_5a7860
public loc_5a7884
public loc_5a788c
public loc_5a7894
public loc_5a789c
public loc_5a78a4
public loc_5a78ac
public loc_5a78b4
public loc_5a78bc
public loc_5a78d3
.text segment byte public use32 'CODE'
_ZN12COctTreeBase14ReduceBranchesEi:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_5a7850
inc ebp
loc_5a7850:
cmp dword ptr [esi + 028h], ebp
jge short loc_5a78d3
jmp short loc_5a7860
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5a7860:
mov ecx, esi
mov dword ptr ds:[unk_bc12d8], 0
call near ptr _ZN8COctTree10ReduceTreeEv
mov ecx, dword ptr ds:[unk_bc12d8]
xor eax, eax
cmp word ptr [ecx + 0Ah], ax
jl short loc_5a7884
mov eax, 1
loc_5a7884:
cmp word ptr [ecx + 0Ch], 0
jl short loc_5a788c
inc eax
loc_5a788c:
cmp word ptr [ecx + 0Eh], 0
jl short loc_5a7894
inc eax
loc_5a7894:
cmp word ptr [ecx + 010h], 0
jl short loc_5a789c
inc eax
loc_5a789c:
cmp word ptr [ecx + 012h], 0
jl short loc_5a78a4
inc eax
loc_5a78a4:
cmp word ptr [ecx + 014h], 0
jl short loc_5a78ac
inc eax
loc_5a78ac:
cmp word ptr [ecx + 016h], 0
jl short loc_5a78b4
inc eax
loc_5a78b4:
cmp word ptr [ecx + 018h], 0
jl short loc_5a78bc
inc eax
loc_5a78bc:
mov edx, dword ptr [esi + 028h]
dec eax
add edx, eax
mov dword ptr [esi + 028h], edx
mov byte ptr [ecx + 8], 1
call near ptr _ZN8COctTree14RemoveChildrenEv
cmp dword ptr [esi + 028h], ebp
jl short loc_5a7860
loc_5a78d3:
pop esi
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
