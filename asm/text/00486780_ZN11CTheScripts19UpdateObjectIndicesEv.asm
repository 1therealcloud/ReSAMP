.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CTheScripts15UsedObjectArrayE:byte
extern _ZN11CTheScripts19NumberOfUsedObjectsE:byte
extern unk_a44b88:byte
public _ZN11CTheScripts19UpdateObjectIndicesEv
public loc_486790
public loc_4867bc
.text segment byte public use32 'CODE'
_ZN11CTheScripts19UpdateObjectIndicesEv:
push esi
mov esi, 1
cmp word ptr ds:[_ZN11CTheScripts19NumberOfUsedObjectsE], si
jbe short loc_4867bc
nop
loc_486790:
movzx eax, si
imul eax, eax, 01Ch
lea ecx, [eax + unk_a44b88]
push ecx
lea eax, [eax + _ZN11CTheScripts15UsedObjectArrayE]
push eax
mov dword ptr [ecx], 0FFFFFFFFh
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
inc esi
cmp si, word ptr ds:[_ZN11CTheScripts19NumberOfUsedObjectsE]
jb short loc_486790
loc_4867bc:
pop esi
ret
db 090h,090h
.text ends
end
