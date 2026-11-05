.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public sub_611e90
public loc_611ea4
public loc_611eb2
public loc_611ec9
public loc_611ed0
public loc_611eed
public loc_611efe
public loc_611f08
public loc_611f14
.text segment byte public use32 'CODE'
sub_611e90:
sub esp, 8
push ebp
push esi
push edi
xor edi, edi
mov edx, ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 0Ch], edi
xor eax, eax
loc_611ea4:
cmp word ptr [edx + eax*2], 0
jl short loc_611eb2
inc edi
inc eax
cmp eax, 017h
jl short loc_611ea4
loc_611eb2:
or eax, 0FFFFFFFFh
mov esi, 03E7h
xor ebp, ebp
test edi, edi
mov dword ptr [esp + 0Ch], edi
mov ecx, esi
jle short loc_611f08
push ebx
jmp short loc_611ed0
loc_611ec9:
mov edx, dword ptr [esp + 014h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_611ed0:
movsx edx, word ptr [edx + ebp*2]
mov ebx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edi, word ptr [ebx + 8]
cmp edi, esi
jl short loc_611eed
jne short loc_611efe
movsx edi, byte ptr [ebx + 050h]
cmp edi, ecx
jge short loc_611efe
loc_611eed:
mov eax, edx
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx esi, word ptr [edx + 8]
movsx ecx, byte ptr [edx + 050h]
loc_611efe:
mov edx, dword ptr [esp + 010h]
inc ebp
cmp ebp, edx
jl short loc_611ec9
pop ebx
loc_611f08:
cmp ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
jle short loc_611f14
or eax, 0FFFFFFFFh
loc_611f14:
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
