.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c97900:byte
extern unk_c9b920:byte
public _RtAnimAnimationCreate
public loc_7cce5a
public loc_7cce66
public loc_7cce8e
public loc_7ccea6
public loc_7ccefd
.text segment byte public use32 'CODE'
_RtAnimAnimationCreate:
mov edx, dword ptr ds:[unk_c97900]
sub esp, 8
xor eax, eax
push esi
push edi
test edx, edx
jle short loc_7cce66
mov esi, dword ptr [esp + 014h]
mov ecx, offset unk_c9b920
loc_7cce5a:
cmp dword ptr [ecx], esi
je short loc_7cce8e
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7cce5a
loc_7cce66:
push 2
mov dword ptr [esp + 0Ch], 01B7h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7cce8e:
lea esi, [eax + eax*2]
shl esi, 4
add esi, offset unk_c9b920
test esi, esi
jne short loc_7ccea6
pop edi
xor eax, eax
pop esi
add esp, 8
ret
loc_7ccea6:
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 018h]
imul ecx, edi
mov edx, dword ptr [esi + 02Ch]
push 03001Bh
lea eax, [ecx + edx*1 + 018h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0134h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
lea ecx, [eax + 018h]
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax], esi
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr [esi + 02Ch]
add esp, 8
test edx, edx
jle short loc_7ccefd
mov edx, dword ptr [esi + 8]
imul edx, edi
add edx, ecx
pop edi
mov dword ptr [eax + 014h], edx
pop esi
add esp, 8
ret
loc_7ccefd:
pop edi
mov dword ptr [eax + 014h], 0
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
