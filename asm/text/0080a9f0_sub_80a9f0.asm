.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public sub_80a9f0
public loc_80aa11
public loc_80aa2a
.text segment byte public use32 'CODE'
sub_80a9f0:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_80aa2a
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0120h]
add esp, 4
cmp eax, 020h
jl short loc_80aa11
xor eax, eax
pop esi
ret
loc_80aa11:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 0Ch]
push esi
call dword ptr [ecx + 0F8h]
add esp, 8
mov eax, esi
pop esi
ret
loc_80aa2a:
mov esi, dword ptr [esp + 8]
mov eax, esi
mov byte ptr [esi], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
