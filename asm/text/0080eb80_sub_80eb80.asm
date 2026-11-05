.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern sub_80ecb0:near
extern unk_c9bc60:byte
public sub_80eb80
public loc_80ebd9
public loc_80ebf6
public loc_80ebfd
public loc_80ec29
.text segment byte public use32 'CODE'
sub_80eb80:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
mov ecx, dword ptr [eax + 0150h]
push ebx
cmp ecx, 3
jne near ptr loc_80ec29
push 030409h
push 02Ch
call dword ptr [eax + 0134h]
mov ebx, eax
add esp, 8
test ebx, ebx
je short loc_80ebfd
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_80ebd9
push ebx
call near ptr sub_80ecb0
add esp, 4
test eax, eax
jne short loc_80ebf6
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
add esp, 4
mov eax, ebx
pop ebx
add esp, 8
ret
loc_80ebd9:
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push edi
lea esi, [ecx + edx*1 + 4]
mov ecx, 0Bh
mov edi, ebx
rep movsd
pop edi
pop esi
loc_80ebf6:
mov eax, ebx
pop ebx
add esp, 8
ret
loc_80ebfd:
push 02Ch
push 080000013h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop ebx
add esp, 8
ret
loc_80ec29:
push 080000018h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
