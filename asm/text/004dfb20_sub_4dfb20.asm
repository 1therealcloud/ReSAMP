.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZdlPv:near
public sub_4dfb20
public loc_4dfb50
.text segment byte public use32 'CODE'
sub_4dfb20:
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, al
je short loc_4dfb50
mov eax, dword ptr [esi]
push eax
call near ptr _ZdlPv
mov ecx, dword ptr [esi + 01Ch]
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
mov edx, dword ptr [esi + 4]
push edx
call near ptr _ZdlPv
mov eax, dword ptr [esi + 020h]
push eax
call near ptr _ZdlPv
add esp, 010h
loc_4dfb50:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
