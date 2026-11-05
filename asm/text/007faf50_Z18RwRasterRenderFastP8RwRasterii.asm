.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z18RwRasterRenderFastP8RwRasterii
.text segment byte public use32 'CODE'
_Z18RwRasterRenderFastP8RwRasterii:
sub esp, 010h
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 018h]
lea edx, [esp + 4]
mov dword ptr [esp + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push edx
push esi
mov dword ptr [esp + 014h], ecx
call dword ptr [eax + 094h]
add esp, 0Ch
mov eax, esi
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
