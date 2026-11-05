.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNodeD2Ev:near
extern _ZN13CQuadTreeNodedlEPv:near
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern _ZN9CIplStore13RemoveAllIplsEv:near
extern _ZN9CIplStore13RemoveIplSlotEi:near
extern _ZN9CIplStore8ms_pPoolE:byte
extern _ZdaPv:near
extern _ZdlPv:near
extern _iplInstBlockNum:byte
extern _iplInstBlocks:byte
public _ZN9CIplStore8ShutdownEv
public loc_405fb4
public loc_405fd5
public loc_40600a
public loc_406014
public loc_40601d
public loc_406030
public loc_40604a
public loc_40606a
.text segment byte public use32 'CODE'
_ZN9CIplStore8ShutdownEv:
push ecx
push ebx
push esi
push edi
call near ptr _ZN9CIplStore13RemoveAllIplsEv
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
xor ebx, ebx
xor esi, esi
xor edi, edi
loc_405fb4:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ecx + esi*1], 0
js short loc_405fd5
mov edx, dword ptr [eax]
add edx, edi
mov dword ptr [esp + 0Ch], edx
je short loc_405fd5
push esi
call near ptr _ZN9CIplStore13RemoveIplSlotEi
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 4
loc_405fd5:
add edi, 034h
inc esi
cmp edi, 03400h
jl short loc_405fb4
cmp eax, ebx
mov esi, eax
je short loc_40601d
mov ecx, dword ptr [eax + 8]
cmp ecx, ebx
lea edi, [eax + 8]
jle short loc_406014
cmp byte ptr [eax + 010h], bl
je short loc_40600a
mov eax, dword ptr [eax]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_40600a:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0Ch], ebx
loc_406014:
push esi
call near ptr _ZdlPv
add esp, 4
loc_40601d:
mov eax, dword ptr ds:[_iplInstBlockNum]
xor esi, esi
cmp eax, ebx
mov dword ptr ds:[_ZN9CIplStore8ms_pPoolE], ebx
jle short loc_40604a
mov edi, edi
loc_406030:
mov edx, dword ptr [esi*4 + _iplInstBlocks]
push edx
call near ptr _ZdaPv
mov eax, dword ptr ds:[_iplInstBlockNum]
add esp, 4
inc esi
cmp esi, eax
jl short loc_406030
loc_40604a:
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
cmp ecx, ebx
mov dword ptr ds:[_iplInstBlockNum], ebx
mov esi, ecx
je short loc_40606a
call near ptr _ZN13CQuadTreeNodeD2Ev
push esi
call near ptr _ZN13CQuadTreeNodedlEPv
add esp, 4
loc_40606a:
pop edi
pop esi
mov dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE], ebx
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
