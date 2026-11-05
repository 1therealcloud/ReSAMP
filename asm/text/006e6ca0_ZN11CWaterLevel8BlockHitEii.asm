.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel29MarkQuadsAndPolysToBeRenderedEiib:near
extern _ZN11CWaterLevel33m_BlocksToBeRenderedOutsideWorldXE:byte
extern _ZN11CWaterLevel33m_BlocksToBeRenderedOutsideWorldYE:byte
extern _ZN11CWaterLevel35m_NumBlocksOutsideWorldToBeRenderedE:byte
extern _ZN5CGame8currAreaE:byte
public _ZN11CWaterLevel8BlockHitEii
public loc_6e6cd2
public loc_6e6ce4
public loc_6e6d04
.text segment byte public use32 'CODE'
_ZN11CWaterLevel8BlockHitEii:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
push edi
mov edi, dword ptr [esp + 010h]
jl short loc_6e6ce4
test edi, edi
jl short loc_6e6cd2
cmp esi, 0Ch
jge short loc_6e6cd2
cmp edi, 0Ch
jge short loc_6e6cd2
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
test edx, edx
setne al
push eax
push edi
push esi
call near ptr _ZN11CWaterLevel29MarkQuadsAndPolysToBeRenderedEiib
add esp, 0Ch
loc_6e6cd2:
test esi, esi
jle short loc_6e6ce4
test edi, edi
jle short loc_6e6ce4
cmp esi, 0Bh
jge short loc_6e6ce4
cmp edi, 0Bh
jl short loc_6e6d04
loc_6e6ce4:
mov eax, dword ptr ds:[_ZN11CWaterLevel35m_NumBlocksOutsideWorldToBeRenderedE]
cmp eax, 046h
jge short loc_6e6d04
mov word ptr [eax*2 + _ZN11CWaterLevel33m_BlocksToBeRenderedOutsideWorldXE], si
mov word ptr [eax*2 + _ZN11CWaterLevel33m_BlocksToBeRenderedOutsideWorldYE], di
inc eax
mov dword ptr ds:[_ZN11CWaterLevel35m_NumBlocksOutsideWorldToBeRenderedE], eax
loc_6e6d04:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
