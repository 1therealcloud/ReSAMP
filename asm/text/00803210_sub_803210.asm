.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9a65c:byte
public sub_803210
public loc_80324f
public loc_803258
public loc_803287
public loc_8032b7
.text segment byte public use32 'CODE'
sub_803210:
mov ecx, dword ptr ds:[unk_c9a65c]
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
mov edx, dword ptr [ecx + eax*1 + 0214h]
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, edx
jle near ptr loc_8032b7
mov ecx, dword ptr [ecx + eax*1 + 0210h]
push 01040018h
test ecx, ecx
push esi
je short loc_80324f
push ecx
call dword ptr [eax + 013Ch]
add esp, 0Ch
jmp short loc_803258
loc_80324f:
call dword ptr [eax + 0134h]
add esp, 8
loc_803258:
test eax, eax
jne short loc_803287
push esi
push 080000013h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 8
ret
loc_803287:
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + edx*1 + 0210h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov dword ptr [ecx + eax*1 + 0214h], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
loc_8032b7:
mov eax, dword ptr [ecx + eax*1 + 0210h]
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
