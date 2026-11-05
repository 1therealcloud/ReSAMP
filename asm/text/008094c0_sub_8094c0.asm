.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public sub_8094c0
public loc_8094d3
public loc_8094f0
.text segment byte public use32 'CODE'
sub_8094c0:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_8094d3
mov edi, dword ptr [esi]
jmp short loc_8094f0
loc_8094d3:
mov eax, dword ptr [esi]
test eax, eax
je short loc_8094f0
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi], 0
xor edi, edi
loc_8094f0:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 4
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
