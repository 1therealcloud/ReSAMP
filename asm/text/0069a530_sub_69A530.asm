.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858ce8:byte
public _sub_69A530
public loc_69a560
public loc_69a590
public loc_69a5d3
public loc_69a5e8
public loc_69a60a
public loc_69a60e
.text segment byte public use32 'CODE'
_sub_69A530:
sub esp, 014h
mov eax, dword ptr [esp + 01Ch]
cmp dword ptr [eax], 0
mov dword ptr [esp + 4], 0
jle near ptr loc_69a60e
mov ecx, dword ptr [esp + 018h]
push ebx
push ebp
add eax, 4
push esi
mov dword ptr [esp + 0Ch], eax
push edi
jmp short loc_69a560
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69a560:
mov esi, dword ptr [ecx]
cmp esi, 018h
jge near ptr loc_69a60a
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 020h], edx
xor edx, edx
test esi, esi
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 01Ch], ebp
jle short loc_69a5d3
lea edi, [ecx + 0Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69a590:
fld dword ptr [edi - 8]
fsub dword ptr [esp + 018h]
fld dword ptr [edi - 4]
fsub dword ptr [esp + 01Ch]
fld dword ptr [edi]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858ce8]
fnstsw ax
test ah, 5
jnp short loc_69a5e8
mov eax, dword ptr [ecx]
inc edx
add edi, 0Ch
cmp edx, eax
jl short loc_69a590
loc_69a5d3:
lea eax, [esi + esi*2]
lea edx, [ecx + eax*4 + 4]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], eax
inc dword ptr [ecx]
loc_69a5e8:
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 02Ch]
mov esi, dword ptr [edx]
inc eax
add edi, 0Ch
cmp eax, esi
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], edi
jl near ptr loc_69a560
loc_69a60a:
pop edi
pop esi
pop ebp
pop ebx
loc_69a60e:
add esp, 014h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
