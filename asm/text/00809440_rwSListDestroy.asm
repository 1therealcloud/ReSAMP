.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rwSListDestroy
public loc_80946e
.text segment byte public use32 'CODE'
__rwSListDestroy:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
test eax, eax
je short loc_80946e
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_80946e
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi], 0
mov dword ptr [esi + 8], 0
loc_80946e:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 4
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
