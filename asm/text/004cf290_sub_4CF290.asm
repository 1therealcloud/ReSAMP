.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _sub_4CF290
public loc_4cf2b0
public loc_4cf2bc
public loc_4cf2c3
.text segment byte public use32 'CODE'
_sub_4CF290:
mov eax, dword ptr [esp + 4]
push esi
push edi
push eax
mov edi, ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
movsx esi, word ptr [edi + 8]
add esp, 4
xor ecx, ecx
test esi, esi
jle short loc_4cf2bc
mov edi, dword ptr [edi + 4]
mov edx, edi
loc_4cf2b0:
cmp dword ptr [edx], eax
je short loc_4cf2c3
inc ecx
add edx, 0Ch
cmp ecx, esi
jl short loc_4cf2b0
loc_4cf2bc:
pop edi
pop esi
xor eax, eax
ret 4
loc_4cf2c3:
lea ecx, [ecx + ecx*2]
lea eax, [edi + ecx*4]
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
