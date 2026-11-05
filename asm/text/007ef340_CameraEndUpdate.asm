.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _CameraEndUpdate
public loc_7ef36b
.text segment byte public use32 'CODE'
_CameraEndUpdate:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push 0
mov eax, dword ptr [eax + 070h]
push esi
push 0
call eax
add esp, 0Ch
test eax, eax
je short loc_7ef36b
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, esi
pop esi
mov dword ptr [ecx], 0
ret
loc_7ef36b:
xor eax, eax
pop esi
ret
db 090h
.text ends
end
