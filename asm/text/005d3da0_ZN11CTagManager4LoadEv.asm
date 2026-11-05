.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern unk_a9a8c4:byte
public _ZN11CTagManager4LoadEv
public loc_5d3dc1
public loc_5d3dda
.text segment byte public use32 'CODE'
_ZN11CTagManager4LoadEv:
push esi
push 4
push offset _ZN11CTagManager10ms_numTagsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
add esp, 8
xor esi, esi
test eax, eax
jbe short loc_5d3dda
push edi
mov edi, offset unk_a9a8c4
loc_5d3dc1:
push 1
push edi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
add esp, 8
inc esi
add edi, 8
cmp esi, eax
jb short loc_5d3dc1
pop edi
loc_5d3dda:
mov al, 1
pop esi
ret
db 090h,090h
.text ends
end
