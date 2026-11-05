.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z13RwRGBAToPixelP6RwRGBAi
.text segment byte public use32 'CODE'
_Z13RwRGBAToPixelP6RwRGBAi:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 0Ch]
push ecx
push edx
call dword ptr [eax + 050h]
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
ret
db 090h
.text ends
end
