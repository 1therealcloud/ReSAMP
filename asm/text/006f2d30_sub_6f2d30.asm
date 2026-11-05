.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6f2d30
public loc_6f2d49
public loc_6f2d52
public loc_6f2d67
public loc_6f2d72
.text segment byte public use32 'CODE'
sub_6f2d30:
push esi
mov esi, dword ptr [esp + 0Ch]
mov byte ptr [esi], 0
mov eax, dword ptr [ecx + 0F0h]
test eax, eax
jne short loc_6f2d49
or eax, 0FFFFFFFFh
pop esi
ret 8
loc_6f2d49:
push edi
mov edi, dword ptr [esp + 0Ch]
xor eax, eax
mov edx, ecx
loc_6f2d52:
cmp dword ptr [edx], edi
je short loc_6f2d67
inc eax
add edx, 010h
cmp eax, 0Fh
jl short loc_6f2d52
pop edi
or eax, 0FFFFFFFFh
pop esi
ret 8
loc_6f2d67:
mov edx, eax
shl edx, 4
lea ecx, [edx + ecx*1 + 4]
sub esi, ecx
loc_6f2d72:
mov dl, byte ptr [ecx]
mov byte ptr [esi + ecx*1], dl
inc ecx
test dl, dl
jne short loc_6f2d72
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
