.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9a65c:byte
public _RwImageGammaCorrect
public loc_803e82
public loc_803ebc
public loc_803ec8
public loc_803ee1
public loc_803f0e
public loc_803f2d
public loc_803f68
public loc_803f7f
public loc_803fac
.text segment byte public use32 'CODE'
_RwImageGammaCorrect:
mov eax, dword ptr [esp + 4]
sub esp, 8
mov ecx, dword ptr [eax + 0Ch]
push ebx
push ebp
push esi
cmp ecx, 4
push edi
je near ptr loc_803f2d
cmp ecx, 8
je near ptr loc_803f2d
cmp ecx, 020h
je short loc_803e82
push 080000008h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_803e82:
mov edi, dword ptr [eax + 014h]
mov ebp, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 8]
test edi, edi
jne short loc_803ebc
push 080000016h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_803ebc:
test ecx, ecx
jle near ptr loc_803fac
mov dword ptr [esp + 01Ch], ecx
loc_803ec8:
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
test ebp, ebp
lea edx, [ecx + edx*1 + 0Ch]
je short loc_803f0e
lea ecx, [edi + 2]
mov esi, ebp
loc_803ee1:
xor ebx, ebx
mov bl, byte ptr [ecx - 2]
add ecx, 4
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx - 6], bl
xor ebx, ebx
mov bl, byte ptr [ecx - 5]
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx - 5], bl
xor ebx, ebx
mov bl, byte ptr [ecx - 4]
dec esi
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx - 4], bl
mov bl, byte ptr [ecx - 3]
mov byte ptr [ecx - 3], bl
jne short loc_803ee1
loc_803f0e:
mov edx, dword ptr [eax + 010h]
mov ecx, dword ptr [esp + 01Ch]
add edi, edx
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne short loc_803ec8
mov ecx, dword ptr [eax]
pop edi
or ecx, 2
pop esi
pop ebp
mov dword ptr [eax], ecx
pop ebx
add esp, 8
ret
loc_803f2d:
mov edi, dword ptr [eax + 018h]
mov esi, 1
shl esi, cl
test edi, edi
jne short loc_803f68
push 080000016h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_803f68:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
test esi, esi
lea edx, [edx + ecx*1 + 0Ch]
je short loc_803fac
lea ecx, [edi + 2]
loc_803f7f:
xor ebx, ebx
mov bl, byte ptr [ecx - 2]
add ecx, 4
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx - 6], bl
xor ebx, ebx
mov bl, byte ptr [ecx - 5]
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx - 5], bl
xor ebx, ebx
mov bl, byte ptr [ecx - 4]
dec esi
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ecx - 4], bl
mov bl, byte ptr [ecx - 3]
mov byte ptr [ecx - 3], bl
jne short loc_803f7f
loc_803fac:
mov ecx, dword ptr [eax]
pop edi
or ecx, 2
pop esi
pop ebp
mov dword ptr [eax], ecx
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
