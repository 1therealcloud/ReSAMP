.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public sub_611e10
public loc_611e17
public loc_611e25
public loc_611e30
public loc_611e40
public loc_611e75
public loc_611e82
.text segment byte public use32 'CODE'
sub_611e10:
sub esp, 8
xor edx, edx
xor eax, eax
loc_611e17:
cmp word ptr [ecx + eax*2], 0
jl short loc_611e25
inc edx
inc eax
cmp eax, 017h
jl short loc_611e17
loc_611e25:
push ebx
push ebp
push esi
lea esi, [edx - 1]
push edi
mov dword ptr [esp + 014h], esi
loc_611e30:
xor dl, dl
xor eax, eax
test esi, esi
jle short loc_611e82
jmp short loc_611e40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_611e40:
mov si, word ptr [ecx + eax*2 + 2]
movsx edi, word ptr [ecx + eax*2]
mov ebp, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ebx, si
mov ebx, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 010h], eax
mov al, byte ptr [ebp + 050h]
cmp al, byte ptr [ebx + 050h]
mov eax, dword ptr [esp + 010h]
jge short loc_611e75
mov word ptr [ecx + eax*2], si
mov word ptr [ecx + eax*2 + 2], di
mov dl, 1
loc_611e75:
mov esi, dword ptr [esp + 014h]
inc eax
cmp eax, esi
jl short loc_611e40
test dl, dl
jne short loc_611e30
loc_611e82:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
