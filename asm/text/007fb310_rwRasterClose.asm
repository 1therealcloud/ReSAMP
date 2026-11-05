.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c980d8:byte
extern unk_c980dc:byte
public __rwRasterClose
public loc_7fb33f
.text segment byte public use32 'CODE'
__rwRasterClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
mov eax, dword ptr [ecx + eax*1 + 060h]
test eax, eax
je short loc_7fb33f
push eax
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c980d8]
add esp, 4
mov dword ptr [eax + edx*1 + 060h], 0
loc_7fb33f:
mov eax, dword ptr ds:[unk_c980dc]
dec eax
mov dword ptr ds:[unk_c980dc], eax
mov eax, dword ptr [esp + 4]
ret
db 090h
.text ends
end
