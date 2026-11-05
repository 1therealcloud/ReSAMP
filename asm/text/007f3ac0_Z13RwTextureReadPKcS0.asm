.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aNull_1:byte
extern unk_c97b4c:byte
public _Z13RwTextureReadPKcS0_
public loc_7f3aed
public loc_7f3b37
public loc_7f3b5d
public loc_7f3b89
public loc_7f3ba1
.text segment byte public use32 'CODE'
_Z13RwTextureReadPKcS0_:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
push esi
call dword ptr [ecx + eax*1 + 018h]
add esp, 4
test eax, eax
je short loc_7f3aed
mov ecx, dword ptr [eax + 054h]
pop edi
inc ecx
pop esi
mov dword ptr [eax + 054h], ecx
add esp, 8
ret
loc_7f3aed:
mov edi, dword ptr [esp + 018h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97b4c]
push edi
push esi
call dword ptr [eax + edx*1 + 014h]
add esp, 8
test eax, eax
jne short loc_7f3b5d
test edi, edi
mov dword ptr [esp + 8], 1
je short loc_7f3b37
push edi
push esi
push 016h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7f3b37:
push offset aNull_1
push esi
push 016h
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7f3b5d:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr [edx + ecx*1 + 010h]
test ecx, ecx
je short loc_7f3ba1
mov edx, dword ptr [eax + 4]
test edx, edx
je short loc_7f3b89
mov edx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 8]
mov dword ptr [edx], esi
mov edx, dword ptr [eax + 8]
mov esi, dword ptr [eax + 0Ch]
mov dword ptr [edx + 4], esi
loc_7f3b89:
mov dword ptr [eax + 4], ecx
mov esi, dword ptr [ecx + 8]
add ecx, 8
lea edx, [eax + 8]
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [edx], esi
mov esi, dword ptr [ecx]
mov dword ptr [esi + 4], edx
mov dword ptr [ecx], edx
loc_7f3ba1:
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
