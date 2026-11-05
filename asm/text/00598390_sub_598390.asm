.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_598390
public loc_5983a8
public loc_5983b9
public loc_5983c8
.text segment byte public use32 'CODE'
sub_598390:
push esi
mov esi, dword ptr [ecx + 043A8h]
xor eax, eax
test esi, esi
jle short loc_5983c8
push edi
mov edi, dword ptr [esp + 0Ch]
lea edx, [ecx + 043ACh]
loc_5983a8:
cmp dword ptr [edx], edi
je short loc_5983b9
inc eax
add edx, 01Ch
cmp eax, esi
jl short loc_5983a8
pop edi
pop esi
ret 8
loc_5983b9:
mov dl, byte ptr [esp + 010h]
imul eax, eax, 01Ch
pop edi
mov byte ptr [eax + ecx*1 + 043C4h], dl
loc_5983c8:
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
