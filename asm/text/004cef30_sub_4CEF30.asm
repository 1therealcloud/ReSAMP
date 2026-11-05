.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZdlPv:near
extern _vmt_85C6CC:byte
public _sub_4CEF30
public loc_4cef49
public loc_4cef59
.text segment byte public use32 'CODE'
_sub_4CEF30:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esi], offset _vmt_85C6CC
je short loc_4cef49
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4cef49:
test byte ptr [esp + 8], 1
je short loc_4cef59
push esi
call near ptr _ZdlPv
add esp, 4
loc_4cef59:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
