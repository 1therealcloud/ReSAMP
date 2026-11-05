.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _time:near
extern unknown_libname_40:near
public sub_80e9e0
public loc_80ea32
.text segment byte public use32 'CODE'
sub_80e9e0:
push ecx
db 08Dh,044h,024h,00h ; lea eax, [esp]
push esi
push eax
call near ptr _time
lea ecx, [esp + 8]
push ecx
call near ptr unknown_libname_40
mov esi, eax
add esp, 8
test esi, esi
je short loc_80ea32
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0120h]
mov ecx, dword ptr [esp + 014h]
add esp, 4
dec ecx
cmp eax, ecx
jae short loc_80ea32
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 010h]
push esi
call dword ptr [edx + 0F8h]
add esp, 8
mov eax, esi
pop esi
pop ecx
ret
loc_80ea32:
xor eax, eax
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
