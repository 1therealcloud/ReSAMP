.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
extern sub_404700:near
extern unk_858a20:byte
extern unk_858a24:byte
public _ZN9CIplStore14HaveIplsLoadedERK7CVectori
public loc_405630
public loc_4056c0
public loc_4056cd
public loc_4056cf
public loc_4056d8
public loc_4056f2
public loc_4056f6
public loc_405707
public loc_40570f
.text segment byte public use32 'CODE'
_ZN9CIplStore14HaveIplsLoadedERK7CVectori:
mov eax, dword ptr [esp + 8]
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
push eax
push ebp
call near ptr sub_404700
mov edi, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 8
mov edx, 1
mov esi, 034h
xor ebx, ebx
jmp short loc_405630
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_405630:
mov ecx, dword ptr [edi + 4]
cmp byte ptr [edx + ecx*1], 0
js near ptr loc_4056d8
mov ecx, dword ptr [edi]
add ecx, esi
je near ptr loc_4056d8
cmp byte ptr [ecx + 02Eh], bl
je near ptr loc_4056d8
fld dword ptr [ebp]
mov eax, dword ptr [ebp + 4]
fld dword ptr [ecx]
mov dword ptr [esp + 014h], eax
fsub dword ptr ds:[unk_858a24]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jnp short loc_4056cd
fld dword ptr [ecx + 8]
fsub dword ptr ds:[unk_858a20]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_4056cf
fld dword ptr [ecx + 0Ch]
fsub dword ptr ds:[unk_858a24]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_4056cf
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_858a20]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_4056cf
cmp byte ptr [ecx + 02Dh], bl
jne short loc_4056cf
cmp byte ptr [ecx + 02Fh], bl
jne short loc_4056cf
cmp edx, 0100h
jge short loc_40570f
mov ecx, edx
imul ecx, ecx, 034h
loc_4056c0:
mov eax, dword ptr [edi + 4]
test byte ptr [edx + eax*1], 080h
je short loc_4056f2
xor eax, eax
jmp short loc_4056f6
loc_4056cd:
fstp st(0)
loc_4056cf:
mov byte ptr [ecx + 02Eh], bl
mov edi, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_4056d8:
add esi, 034h
inc edx
cmp esi, 03400h
jl near ptr loc_405630
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
loc_4056f2:
mov eax, dword ptr [edi]
add eax, ecx
loc_4056f6:
inc edx
add ecx, 034h
cmp eax, ebx
je short loc_405707
mov byte ptr [eax + 02Eh], bl
mov edi, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_405707:
cmp ecx, 03400h
jl short loc_4056c0
loc_40570f:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
