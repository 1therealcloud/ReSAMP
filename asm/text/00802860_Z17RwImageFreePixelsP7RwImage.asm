.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z17RwImageFreePixelsP7RwImage
.text segment byte public use32 'CODE'
_Z17RwImageFreePixelsP7RwImage:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push eax
call dword ptr [ecx + 0138h]
xor eax, eax
add esp, 4
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esi]
and al, 0FEh
mov dword ptr [esi], eax
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
