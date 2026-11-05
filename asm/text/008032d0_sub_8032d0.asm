.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public sub_8032d0
public loc_8032ff
.text segment byte public use32 'CODE'
sub_8032d0:
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
mov edi, dword ptr [esp + 8]
push edi
call dword ptr [eax + 0C4h]
add esp, 4
test eax, eax
je short loc_8032ff
push esi
mov esi, dword ptr [esp + 010h]
push edi
call dword ptr [esi]
add esp, 4
mov dword ptr [esi + 4], eax
test eax, eax
pop esi
je short loc_8032ff
xor eax, eax
pop edi
ret
loc_8032ff:
mov eax, edi
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
