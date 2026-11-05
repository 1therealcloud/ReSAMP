.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c92514:byte
extern unk_c92518:byte
public _Z16_rpMaterialClosePvii
public loc_74d97d
.text segment byte public use32 'CODE'
_Z16_rpMaterialClosePvii:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c92514]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_74d97d
push eax
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c92514]
add esp, 4
mov dword ptr [eax + edx*1], 0
loc_74d97d:
mov eax, dword ptr ds:[unk_c92518]
dec eax
mov dword ptr ds:[unk_c92518], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h
.text ends
end
