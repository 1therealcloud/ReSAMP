.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN11CCheckpoint6RenderEv:near
extern _raceCheckpoints:byte
extern unk_c7f858:byte
public _ZN12CCheckpoints6RenderEv
public loc_726066
public loc_726074
.text segment byte public use32 'CODE'
_ZN12CCheckpoints6RenderEv:
push esi
mov esi, offset _raceCheckpoints
loc_726066:
mov al, byte ptr [esi + 2]
test al, al
je short loc_726074
mov ecx, esi
call near ptr _ZN11CCheckpoint6RenderEv
loc_726074:
add esi, 038h
cmp esi, offset unk_c7f858
jl short loc_726066
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [eax + 020h]
add esp, 8
pop esi
ret
.text ends
end
