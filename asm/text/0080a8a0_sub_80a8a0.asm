.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern __rwStringStreamFindAndRead:near
extern unk_c9a6f8:byte
public sub_80a8a0
public loc_80a8f8
public loc_80a917
.text segment byte public use32 'CODE'
sub_80a8a0:
push ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a6f8]
push esi
push edi
mov edx, dword ptr [ecx + eax*1]
push 030412h
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 8
test esi, esi
je short loc_80a917
mov ecx, 8
xor eax, eax
mov edi, esi
push 4
rep stosd
stosb
mov edi, dword ptr [esp + 014h]
lea eax, [esp + 0Ch]
push eax
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
cmp eax, edi
jne short loc_80a8f8
push edi
push esi
call near ptr __rwStringStreamFindAndRead
add esp, 8
cmp eax, esi
je short loc_80a917
loc_80a8f8:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a6f8]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ecx
ret
loc_80a917:
mov eax, esi
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h
.text ends
end
