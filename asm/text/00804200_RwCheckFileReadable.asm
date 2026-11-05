.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern aRb_0:byte
public __RwCheckFileReadable
public loc_804236
.text segment byte public use32 'CODE'
__RwCheckFileReadable:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push offset aRb_0
push eax
call dword ptr [ecx + 0C8h]
add esp, 8
xor edx, edx
test eax, eax
setne dl
test eax, eax
mov esi, edx
je short loc_804236
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0CCh]
add esp, 4
loc_804236:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
