.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CurrentPresetView:byte
extern _NumPresetViews:byte
extern _PresetViews:byte
extern _RsDestroyPresetViews:near
extern _RsErrorMessage:near
extern _RwEngineInstance:byte
extern _RwOsGetFileInterface:near
extern _ViewsFileName:byte
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _isprint:near
extern _psPathnameCreate:near
extern _psPathnameDestroy:near
extern aFFFFFFF:byte
extern aOutOfMemoryNot:byte
extern aR:byte
extern aSD:byte
extern aView:byte
public _RsLoadPresetViews
public loc_619dd0
public loc_619df4
public loc_619e09
public loc_619e11
public loc_619e87
public loc_619f26
public loc_619f3f
public loc_619f46
public loc_619f5e
public loc_619f78
.text segment byte public use32 'CODE'
_RsLoadPresetViews:
sub esp, 045Ch
push ebx
push ebp
push esi
push edi
call near ptr _RsDestroyPresetViews
mov dword ptr ds:[_CurrentPresetView], 0FFFFFFFFh
call near ptr _RwOsGetFileInterface
mov ebp, eax
test ebp, ebp
je near ptr loc_619f46
push offset _ViewsFileName
call near ptr _psPathnameCreate
mov esi, eax
push offset aR
push esi
call dword ptr [ebp + 4]
push esi
mov ebx, eax
call near ptr _psPathnameDestroy
add esp, 010h
test ebx, ebx
je near ptr loc_619f46
push ebx
lea eax, [esp + 070h]
push 03FFh
push eax
call dword ptr [ebp + 014h]
add esp, 0Ch
test eax, eax
je near ptr loc_619f3f
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_619dd0:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 06Ch]
push ecx
call dword ptr [edx + 0120h]
mov al, byte ptr [esp + 070h]
add esp, 4
test al, al
lea edi, [esp + 06Ch]
lea esi, [esp + 06Ch]
je short loc_619e11
loc_619df4:
movzx eax, byte ptr [esi]
push eax
call near ptr _isprint
add esp, 4
test eax, eax
je short loc_619e09
mov cl, byte ptr [esi]
mov byte ptr [edi], cl
inc edi
loc_619e09:
mov al, byte ptr [esi + 1]
inc esi
test al, al
jne short loc_619df4
loc_619e11:
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 034h]
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 08Ch]
push offset aFFFFFFF
push ecx
mov byte ptr [edi], 0
call dword ptr [edx + 0130h]
add esp, 028h
cmp eax, 7
jl near ptr loc_619f26
jne short loc_619e87
mov eax, dword ptr ds:[_NumPresetViews]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push offset aView
lea ecx, [esp + 034h]
push offset aSD
push ecx
call dword ptr [edx + 0F0h]
add esp, 010h
loc_619e87:
push 0
push 024h
call near ptr _ZN10CMemoryMgr6MallocEj
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_619f5e
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 0Ch], edx
mov eax, dword ptr [esp + 028h]
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 014h], ecx
mov edx, dword ptr [esp + 010h]
lea eax, [esp + 02Ch]
mov dword ptr [esi + 018h], edx
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push eax
call dword ptr [ecx + 0120h]
add esp, 4
inc eax
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
test eax, eax
mov dword ptr [esi + 01Ch], eax
je near ptr loc_619f78
lea edx, [esp + 02Ch]
push edx
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0F8h]
mov eax, dword ptr ds:[_NumPresetViews]
mov ecx, dword ptr ds:[_PresetViews]
add esp, 8
inc eax
mov dword ptr [esi + 020h], ecx
mov dword ptr ds:[_PresetViews], esi
mov dword ptr ds:[_NumPresetViews], eax
loc_619f26:
push ebx
lea edx, [esp + 070h]
push 03FFh
push edx
call dword ptr [ebp + 014h]
add esp, 0Ch
test eax, eax
jne near ptr loc_619dd0
loc_619f3f:
push ebx
call dword ptr [ebp + 8]
add esp, 4
loc_619f46:
mov ecx, dword ptr ds:[_NumPresetViews]
pop edi
pop esi
xor eax, eax
test ecx, ecx
pop ebp
setne al
pop ebx
add esp, 045Ch
ret
loc_619f5e:
push offset aOutOfMemoryNot
call near ptr _RsErrorMessage
add esp, 4
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 045Ch
ret
loc_619f78:
push offset aOutOfMemoryNot
call near ptr _RsErrorMessage
push esi
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 045Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
