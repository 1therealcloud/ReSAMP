.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9259c:byte
extern unk_c925ac:byte
public _WorldInitClumpExt
.text segment byte public use32 'CODE'
_WorldInitClumpExt:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925ac]
add ecx, eax
push esi
mov dword ptr [ecx], 0
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9259c]
mov edx, dword ptr [esi + edx*1 + 8]
pop esi
mov dword ptr [ecx + 4], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
