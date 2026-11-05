.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0?$CPool@VCIplFile@@@@QAE@I@Z:near
extern _ZN13CQuadTreeNodeC2ERK5CRecti:near
extern _ZN13CQuadTreeNodenwEj:near
extern _ZN9CIplStore10AddIplSlotEPKc:near
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore8ms_pPoolE:byte
extern _Znwj:near
extern _eh_handler_405ec0:near
extern _iplInstBlockNum:byte
extern aGeneric:byte
extern aIplFiles:byte
extern unk_8e3efc:byte
extern unk_8e3fa8:byte
public _ZN9CIplStore10InitialiseEv
public loc_405f33
public loc_405f35
public loc_405f42
public loc_405f76
public loc_405f78
.text segment byte public use32 'CODE'
_ZN9CIplStore10InitialiseEv:
push -1
push offset _eh_handler_405ec0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
push ebx
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 8], 0C53B8000h
mov dword ptr [esp + 014h], 0C53B8000h
mov dword ptr [esp + 010h], 0453B8000h
mov dword ptr [esp + 0Ch], 0453B8000h
mov byte ptr ds:[unk_8e3fa8], bl
jne short loc_405f42
push 014h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
cmp eax, ebx
mov dword ptr [esp + 020h], ebx
je short loc_405f33
push offset aIplFiles
push 0100h
mov ecx, eax
call near ptr ??0?$CPool@VCIplFile@@@@QAE@I@Z
jmp short loc_405f35
loc_405f33:
xor eax, eax
loc_405f35:
mov dword ptr [esp + 020h], 0FFFFFFFFh
mov dword ptr ds:[_ZN9CIplStore8ms_pPoolE], eax
loc_405f42:
push offset aGeneric
call near ptr _ZN9CIplStore10AddIplSlotEPKc
push 028h
call near ptr _ZN13CQuadTreeNodenwEj
add esp, 8
mov dword ptr [esp + 4], eax
cmp eax, ebx
mov dword ptr [esp + 020h], 1
je short loc_405f76
push 3
lea ecx, [esp + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN13CQuadTreeNodeC2ERK5CRecti
jmp short loc_405f78
loc_405f76:
xor eax, eax
loc_405f78:
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[_iplInstBlockNum], ebx
mov dword ptr ds:[unk_8e3efc], ebx
mov dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE], eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
