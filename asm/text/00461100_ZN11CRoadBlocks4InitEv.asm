.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CRoadBlocks13NumRoadBlocksE:byte
extern _ZN11CRoadBlocks14RoadBlockNodesE:byte
extern _ZN11CRoadBlocks26bGenerateDynamicRoadBlocksE:byte
extern _ZN11CRoadBlocks7InOrOutE:byte
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataPathsRoadb:byte
extern mode:byte
extern unk_a43ad0:byte
extern unk_a43c90:byte
public _ZN11CRoadBlocks4InitEv
public loc_46112c
public loc_46115c
.text segment byte public use32 'CODE'
_ZN11CRoadBlocks4InitEv:
push esi
push edi
mov ecx, 051h
mov eax, 01010101h
mov edi, offset _ZN11CRoadBlocks7InOrOutE
rep stosd
push offset mode
push offset aDataPathsRoadb
mov byte ptr ds:[_ZN11CRoadBlocks26bGenerateDynamicRoadBlocksE], 0
stosb
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push 4
loc_46112c:
mov esi, eax
push offset _ZN11CRoadBlocks13NumRoadBlocksE
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 0514h
push offset _ZN11CRoadBlocks14RoadBlockNodesE
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 024h
pop edi
mov eax, offset unk_a43ad0
pop esi
lea esp, [esp]
loc_46115c:
mov byte ptr [eax], 0
add eax, 01Ch
cmp eax, offset unk_a43c90
jl short loc_46115c
ret
jmp short loc_46112c
db 0EBh,089h ; jmp 0x4610f7
nop
nop
.text ends
end
