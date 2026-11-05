.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rpSkinSplitDataDestroy:near
extern unk_c978b8:byte
public _RpSkinDestroy
public loc_7c77bb
.text segment byte public use32 'CODE'
_RpSkinDestroy:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 03Ch]
test eax, eax
je short loc_7c77bb
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_7c77bb:
push esi
call near ptr __rpSkinSplitDataDestroy
mov ecx, dword ptr ds:[unk_c978b8]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push ecx
call dword ptr [edx + 0148h]
add esp, 0Ch
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
