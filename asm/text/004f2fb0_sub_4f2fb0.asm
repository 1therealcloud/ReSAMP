.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _unloadQuickTime:near
extern _unloadWmvcore:near
public sub_4f2fb0
public loc_4f2fc6
.text segment byte public use32 'CODE'
sub_4f2fb0:
mov al, byte ptr [ecx + 4]
test al, al
je short loc_4f2fc6
mov eax, dword ptr [ecx]
test eax, eax
je short loc_4f2fc6
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4f2fc6:
call near ptr _unloadWmvcore
jmp near ptr _unloadQuickTime
.text ends
end
