.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_594870
public loc_594880
public loc_59488f
public loc_59489a
public loc_5948a0
public loc_5948b3
.text segment byte public use32 'CODE'
sub_594870:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea edx, [ecx + 010h]
xor eax, eax
mov esi, edx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_594880:
cmp dword ptr [esi], edi
je short loc_59488f
inc eax
add esi, 4
cmp eax, 8
jl short loc_594880
jmp short loc_59489a
loc_59488f:
mov dword ptr [ecx + eax*4 + 010h], 0
dec byte ptr [ecx + 0Fh]
loc_59489a:
mov al, 1
xor ecx, ecx
mov edi, edi
loc_5948a0:
cmp dword ptr [edx], 0
jne short loc_5948b3
inc ecx
add edx, 4
cmp ecx, 8
jl short loc_5948a0
pop edi
pop esi
ret 4
loc_5948b3:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
