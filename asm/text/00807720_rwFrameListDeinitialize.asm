.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rwFrameListDeinitialize
public loc_80773e
.text segment byte public use32 'CODE'
__rwFrameListDeinitialize:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_80773e
mov eax, dword ptr [esi]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
loc_80773e:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
