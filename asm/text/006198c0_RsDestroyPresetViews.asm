.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _NumPresetViews:byte
extern _PresetViews:byte
extern _ZN10CMemoryMgr4FreeEPv:near
public _RsDestroyPresetViews
public loc_6198d0
public loc_6198e3
public loc_6198f3
.text segment byte public use32 'CODE'
_RsDestroyPresetViews:
push esi
mov esi, dword ptr ds:[_PresetViews]
test esi, esi
je short loc_6198f3
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6198d0:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
mov edi, dword ptr [esi + 020h]
je short loc_6198e3
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_6198e3:
push esi
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
test edi, edi
mov esi, edi
jne short loc_6198d0
pop edi
loc_6198f3:
mov dword ptr ds:[_PresetViews], 0
mov dword ptr ds:[_NumPresetViews], 0
mov eax, 1
pop esi
ret
db 090h,090h
.text ends
end
