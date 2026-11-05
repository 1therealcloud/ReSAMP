.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpSkinSplitDataDestroy
public loc_7c8b2e
.text segment byte public use32 'CODE'
__rpSkinSplitDataDestroy:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
mov eax, dword ptr [esi + 030h]
cmp eax, edi
je short loc_7c8b2e
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_7c8b2e:
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 028h], edi
mov dword ptr [esi + 02Ch], edi
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
