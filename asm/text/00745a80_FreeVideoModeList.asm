.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z24RwEngineGetNumVideoModesv:near
extern arrayOfVideomode:byte
public _FreeVideoModeList
public loc_745aa0
public loc_745abd
public loc_745add
.text segment byte public use32 'CODE'
_FreeVideoModeList:
push edi
call near ptr _Z24RwEngineGetNumVideoModesv
mov edi, eax
mov eax, dword ptr ds:[arrayOfVideomode]
test eax, eax
je short loc_745add
push esi
xor esi, esi
test edi, edi
jle short loc_745abd
jmp short loc_745aa0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_745aa0:
mov eax, dword ptr ds:[arrayOfVideomode]
mov ecx, dword ptr [eax + esi*4]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
add esp, 4
inc esi
cmp esi, edi
jl short loc_745aa0
loc_745abd:
mov eax, dword ptr ds:[arrayOfVideomode]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr ds:[arrayOfVideomode], 0
pop esi
loc_745add:
mov eax, 1
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
