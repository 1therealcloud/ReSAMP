.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c97900:byte
extern unk_c9b920:byte
public _RtAnimGetInterpolatorInfo
public loc_7ccdf9
public loc_7cce05
public loc_7cce2c
.text segment byte public use32 'CODE'
_RtAnimGetInterpolatorInfo:
mov edx, dword ptr ds:[unk_c97900]
sub esp, 8
xor eax, eax
push esi
test edx, edx
jle short loc_7cce05
mov esi, dword ptr [esp + 010h]
mov ecx, offset unk_c9b920
loc_7ccdf9:
cmp dword ptr [ecx], esi
je short loc_7cce2c
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7ccdf9
loc_7cce05:
push 2
mov dword ptr [esp + 8], 01B7h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
loc_7cce2c:
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset unk_c9b920
pop esi
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
