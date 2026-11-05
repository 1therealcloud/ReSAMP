.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _eh_handler_4b4a50:near
extern _vmt_CEvent_85B2E0:byte
extern sub_4afdd0:near
public _sub_4B4A50
.text segment byte public use32 'CODE'
_sub_4B4A50:
push -1
push offset _eh_handler_4b4a50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor eax, eax
mov dword ptr [esp + 4], esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], al
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 018h]
push eax
mov dword ptr [esi], offset _vmt_CEvent_85B2E0
call near ptr sub_4afdd0
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h
.text ends
end
